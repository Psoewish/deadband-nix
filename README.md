# Deadband for Nix

[Deadband](https://github.com/broroeror/gamesir-linux-tools) is a Linux GUI for gaming input devices, currently (at the time of writing) covering an array of Gamesir controllers, and the Logitech G502 X LIGHTSPEED mouse. This flake packages it for use on NixOS and configures the appropriate udev rules.

I decided to write this because the existing implementation appears to be stale and had some issues actually running, but more importantly, it's hosted on Codeberg, which is a website that _really_ hates me for some reason. So I decided to do a little refresh and host it here on GitHub instead.

# Usage

There are two ways to run this software using flakes:

## Temporary install via `nix run`

Note that this will not automatically configure udev rules, so it will likely not behave as expected unless you've configured them manually ahead of time.

```nix
nix run github:psoewish/deadband-nix
```

## Install via the module (recommended!)

1. Add the flake input
> [!NOTE]
> You can follow the main branch to get the current tagged release, or you can follow an older version by following a specific branch.
> Versioning starts at 0.8.0, and I won't be backporting unless someone wants or needs an older version (please submit a ticket if you do!)

Follow main
```nix
inputs.deadband-nix.url = "github:psoewish/deadband-nix";
```

Or follow a specific version:
```nix
inputs.deadband-nix.url = "github:psoewish/deadband-nix/v0.8.0"
```

2. Import the module

```nix
imports = [inputs.deadband-nix.nixosModules.default];
```

3. Enable the software

```nix
programs.deadband.enable = true;
```

> [!NOTE]
> In order for the software to recognize Gamesir controller, you need to ensure it's in `XBOX/XInput` mode. The way to do this differs from model to model, but on the G7 PRO this is done via holding `start` + `select` for about a second to "cycle" between XBOX/PS4/Switch modes.

# Credits

- Broroeror for the original application (obviously) [Deadband repo](https://github.com/broroeror/gamesir-linux-tools)
- Epaphroditus for the flake the package definition I largely "stole" [gamesir-linux-tools-nix](https://codeberg.org/Epaphroditus/gamesir-linux-tools-nix)
