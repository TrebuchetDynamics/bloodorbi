#!/bin/sh
# Offline public-reference process check only. See profiles.md for staging.
set -eu
umask 077
export LC_ALL=C GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null
sha256sum "$0"
inputs=$(realpath "$1")
uv=$2
python=$3
upstream=5e8cdcce4b0e2a71c71fc42e68409818750136db
release=d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66
wheel=orbi_cli-0.7.95-py3-none-any.whl
backend=setuptools-80.9.0-py3-none-any.whl
work=$(mktemp -d "$PWD/.orbi/profiles.XXXXXX")
trap 'rm -rf "$work"' EXIT
cd "$work"

check() {
    printf '%s  %s\n' "$1" "$2" | sha256sum -c --quiet -
}

source_pin() {
    repo=$inputs/$1
    head=$(git -C "$repo" rev-parse HEAD)
    branch=$(git -C "$repo" branch --show-current)
    changes=$(git -C "$repo" status --porcelain --ignored -uall)
    if [ "$head" != "$1" ] || [ -n "$branch$changes" ]; then
        echo "Expected clean detached checkout: $1" >&2
        exit 1
    fi
    git -C "$repo" archive --format=tar -o "$work/$1.tar" "$1"
    check "$2" "$1.tar"
    diff -qr package/orbi "$repo/src/orbi"
}

check fa5fc652fa5ed5b44fa8e7dda507f27975c02f59643787fd8ab4bf36f1ba7438 "$uv"
check ce7402fee6629ce791aeb871cd4d1a1e21ad2e90ca4b3236611484053a7e06ac "$python"
check 750627c73a1c7309529ccc71dc0ae1d1daa5b26b58dc7c15b4674cb3431bf0ab "${python%/bin/*}/lib/libpython3.14.so.1.0"
mkdir wheels
cp "$inputs/wheels/$wheel" "$inputs/wheels/$backend" wheels/
check bbb4c5c897d57714e034d668a8d6daf2830ba7dea36032a6fd3f281f8c232252 "wheels/$wheel"
check 062d34222ad13e0cc312a4c02d73f059e86a4acbfbdea8f8f76b28c99f306922 "wheels/$backend"
unzip -q "wheels/$wheel" -d package
source_pin "$upstream" 99b6e2a8ca12ca773d0c6778bcd6d3f96f7ce4fb558b59864f7515e76bb5a679
source_pin "$release" 6aaa0cce3f6e5809610655c881724a83cd60ccc9a011259d0b524419c6f05f80

offline() {
    # uv uses a local socketpair for signals. Deny socket creation and connections.
    calls=socket,connect,bind,listen,accept,accept4
    timeout 30 env -i PATH=/usr/bin:/bin HOME="$HOME" TMPDIR="$HOME" \
        PYTHONDONTWRITEBYTECODE=1 LC_ALL=C COLUMNS=80 \
        strace -f -qq -e signal=none -e trace="$calls" -e inject="$calls":error=EPERM \
        -o "$work/net" "$@" </dev/null
    test -f "$work/net" && test ! -s "$work/net" || {
        echo 'Expected empty network trace' >&2; exit 1;
    }
}

snapshot() {
    tar --sort=name --mtime=@0 --owner=0 --group=0 --numeric-owner -cf "$1" -C "$2" .
}

probe() (
    mkdir -p fixture/home
    cd fixture
    git init -q --template= -b main repo
    git -C repo remote add origin https://example.invalid/synthetic/fixture.git
    flag=$2
    if [ "$1" = override ]; then
        printf 'human_review_gate = true\n' >repo/probe.toml
        set -- ORBI_CONFIG=probe.toml
        digest=80f816c98fba32fd888575ee28594e714b053ed986c9f60830ce79c574e767ee
    else
        set --
        digest=924a020f5d0cb27fb5359c5d77177195ab7bf266be6247d7360b33ab96d4a308
    fi
    snapshot ../before .
    check "$digest" ../before
    (cd repo && HOME=$work/fixture/home offline env "$@" "$work/install/home/.local/bin/orbi" "$flag") \
        >../out 2>../err
    test ! -s ../err || { echo 'Unexpected CLI stderr' >&2; exit 1; }
    snapshot ../after .
    cmp ../before ../after
    case $flag in
        --version) check e4399db660e497e22a1409c0f5b1e0b75d1478ca80df836c994bc88fde00ca66 ../out ;;
        --help) check 1b34f65770177515c9311319538ddaf119cb15d2b253b556514f5d95c19b8be4 ../out ;;
    esac
)

for pin in "$upstream" "$release" "$wheel"; do
    for pass in 1 2; do
        echo "$pin pass $pass"
        mkdir -p install/home
        if [ "$pin" = "$wheel" ]; then
            set -- "$work/wheels/$wheel"
        else
            mkdir install/source
            tar -xf "$pin.tar" -C install/source
            set -- --editable "$work/install/source"
        fi
        (cd install && HOME=$PWD/home offline "$uv" tool install --quiet --offline --no-config --no-cache \
            --no-index --find-links "$work/wheels" --no-python-downloads --python "$python" "$@")
        snapshot installed install
        for variant in default override; do
            for flag in --version --help; do
                echo "$variant $flag"
                probe "$variant" "$flag"
                rm -rf fixture
            done
        done
        snapshot final install
        cmp installed final
        rm -rf install
    done
done
echo 'Public version, help and state matched'
