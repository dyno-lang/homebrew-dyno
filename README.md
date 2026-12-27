# Dyno for Homebrew

[Dyno](https://dyno-lang.org) is a programming language for robots. With
[Homebrew](https://brew.sh), on macOS and Linux:

```sh
brew install dyno-lang/dyno/dyno
```

It gets the release that is built for your computer. For an Intel Mac there is
none, so there it builds from the source and brings Rust for that.

`dyno run` needs a C compiler, which a computer with Homebrew has.

After a new release of Dyno, `./update.sh v0.5.1` points the formula at it.
