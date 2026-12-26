# ArcticC for Homebrew

Install the [ArcticC CLI](https://github.com/zannx/ArcticC) to write and run programs with English or Slovenian keywords. This tap packages ArcticC 2.2.0 from the [official release](https://github.com/zannx/ArcticC/releases/tag/v2.2.0).

## Install and try it

```sh
brew install zannx/arcticc/arcticc
arcticc --version
brew test zannx/arcticc/arcticc
```

Homebrew installs the .NET runtime dependency. If prompted to trust the formula, review [Formula/arcticc.rb](Formula/arcticc.rb) first.

Save this program as `hello.arcticc`.

```arcticc
izpiši("Pozdrav iz ArcticC!");
```

Run it with `arcticc run hello.arcticc`. Read the [handbook](https://arcticc-playground.clean-gecko-7746.chatgpt.site/handbook/index.html) for more examples.

## Platform support

The formula installs the command-line tools. On macOS, use the managed interpreter and project commands. The native compiler and restricted execution support Linux and Windows x64. Native desktop windows require Windows.

## Update or remove

```sh
brew update
brew upgrade zannx/arcticc/arcticc
```

To remove the CLI run `brew uninstall zannx/arcticc/arcticc`. To remove the tap run `brew untap zannx/arcticc`.

[Component licenses](https://github.com/zannx/ArcticC/blob/v2.2.0/LICENSING.md) · [Report an issue](https://github.com/zannx/ArcticC/issues)
