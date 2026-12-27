# Dyno for Homebrew

[Dyno](https://dyno-lang.org) is a programming language for robots. With
[Homebrew](https://brew.sh), on macOS and Linux:

```sh
brew install dyno-lang/dyno/dyno
```

It gets the release that is built for your computer: a Mac with Apple Silicon,
or Linux on x86-64 or ARM. For an Intel Mac there is none, and Homebrew has
stopped building for those. With Rust, Dyno builds from its source there:
`cargo install --git https://github.com/dyno-lang/dyno`.

`dyno run` needs a C compiler, which a computer with Homebrew has.

After a new release of Dyno, `./update.sh v0.5.1` points the formula at it.
