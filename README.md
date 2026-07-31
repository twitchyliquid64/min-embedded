# min-embedded: sideload for embedded-rust tooling

Provides embedded-rust tooling for the [Minimal](https://minimal.dev/) development runtime.

## Usage

Add the sideload to the `[upstream]` section of your project's `minimal.toml`:

```toml
[upstream]
# ...

[[upstream.sideload]]
repo = "https://github.com/twitchyliquid64/min-embedded.git"
branch = "main"
locked_commit = "<commit hash>"
```

We have harnesses for specific processor families, right now just `rp2040`:

```toml

[harness]
use = "rp2040"
```


## Flashing from within a `mip run` task

For tools like `picotool` to successfully detect and flash your MCU, two things need to be true

1. The device file representing the device must have been made available within the flashing task.
2. Your user must have permission to connect to the device.

For (1), you can accomplish this on linux by patching in the part of the filesystem representing USB devices:

```toml
patch.dir."/dev/bus/usb" = "read-write"
```

For (2), the stable way to do it would be to configure udev rules, but as a temporary hack you can
set yourself as the owner (run this outside any minimal tasks):

```shell
sudo chown $USER /dev/bus/usb/<bus-num>/<dev-num>
```
