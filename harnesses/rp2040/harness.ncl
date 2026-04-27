let { harness, .. } = import "minimal.ncl" in
harness {
  name = "rp2040",

  build_packages = ["toolchain", "rust-arm-embedded", "gcc-arm-none-eabi", "pkgconf", "picotool"],
  build_env_vars = {
    # The 'env_state_wiring' attribute on the 'rust' package already wires a
    # state directory `cargo`, set to `$CARGO_HOME`. As such, we set the
    # location for storing built packages to `$CARGO_HOME/build`, so incremental
    # artifacts are stored in the state dir.
    CARGO_BUILD_BUILD_DIR = "{cargo-cache-home}/build",

    # Environment variables that configure the compiler/linker
    # Host
    CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER = "gcc",
    CARGO_TARGET_AARCH64_UNKNOWN_LINUX_GNU_LINKER = "gcc",
    # Embedded target
    CARGO_TARGET_THUMBV6M_NONE_EABI_LINKER = "arm-none-eabi-ld",
  },

  build_cmd = "cargo build --release",
}
