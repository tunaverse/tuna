# Tuna

An extensible computing environment written in Chez Scheme.

## Installation

On Linux and macOS, install the [Tuna kernel](https://github.com/tunaverse/kernel) and its [default plugins](https://github.com/tunaverse/plugins) with:

```sh
curl -fsSL https://raw.githubusercontent.com/tunaverse/kernel/main/install.sh | sh
mkdir -p "${XDG_CONFIG_HOME:-$HOME/.config}/tuna"
[ -e "${XDG_CONFIG_HOME:-$HOME/.config}/tuna/init.ss" ] || curl -fsSL https://raw.githubusercontent.com/tunaverse/plugins/main/init.example.ss -o "${XDG_CONFIG_HOME:-$HOME/.config}/tuna/init.ss"
tuna --install
```
