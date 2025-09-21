# cabal issue 11224: broken extra-libraries-static propagation.

This repo is a reproducer for the issue mentioned in https://github.com/haskell/cabal/issues/11224, to illustrate that
cabal-install does not respect `extra-libraries-static` of dependencies. As in the following illutration:

```
+ my-pkg
   - extra-libraries-static       <- respected
   - extra-libraries              <- respected
   + some-dep
      - extra-libraries-static    <- ignored
      - extra-libraries           <- respected
```

## Reproduce

To run the reproducer, you need a system with musl and curl. You
can use an Alpine docker container. E.g. start the container via:

```sh
docker run -ti --rm alpine:3.22 sh
```

Then execute in order:

```sh
apk add curl curl-dev curl-static gcc git g++ gmp-dev gmp-static libc-dev libffi-dev libunistring libunistring-dev libunistring-static make musl-dev ncurses-dev perl pkgconfig tar xz
curl --proto '=https' --tlsv1.2 -sSf https://get-ghcup.haskell.org | BOOTSTRAP_HASKELL_CABAL_VERSION=latest BOOTSTRAP_HASKELL_NONINTERACTIVE=1 sh
source ~/.ghcup/env
git clone https://github.com/hasufell/cabal-extra-libraries.git
cd cabal-extra-libraries
cabal build --enable-executable-static
```

