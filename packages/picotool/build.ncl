let { standaloneTest, upstream, BuildSpec, Local, OutputBin, OutputData, Source, .. } = import "minimal.ncl" in
let base = upstream "base" in
let cmake = upstream "cmake" in
let gcc = upstream "gcc" in
let glibc = upstream "glibc" in
let libusb = upstream "libusb" in
let make = upstream "make" in
let ninja = upstream "ninja" in
let pkgconf = upstream "pkgconf" in
let toolchain = upstream "toolchain" in

# picotool 2.x requires a sibling pico-sdk source tree (PICO_SDK_PATH) to
# pull headers from at build time. picotool 2.2.0 specifically asks for
# pico-sdk >= 2.1.0 (its enc_bootloader subproject requires >= 2.2.0), so
# we pin pico-sdk to the matching 2.2.0 release here.
let version = "2.2.0" in
let pico_sdk_version = "2.2.0" in
{
  name = "picotool",

  build_deps = [
    { file = "build.sh" } | Local,
    {
      url = "https://github.com/raspberrypi/picotool/archive/refs/tags/%{version}.tar.gz",
      sha256 = "aab3d82fb1e576d97156ddcb962ae7cf290518a5f20d9002ac27e628dc657620",
      extract = true,
    } | Source,
    {
      url = "https://github.com/raspberrypi/pico-sdk/archive/refs/tags/%{pico_sdk_version}.tar.gz",
      sha256 = "dbd8db79015aced4ef35cbaa88051b0d451775010d20202e1c7d2bee69c25b35",
      extract = true,
    } | Source,
    base,
    cmake,
    libusb,
    make,
    ninja,
    pkgconf,
    toolchain,
  ],

  runtime_deps = [
    glibc,
    libusb,
    gcc,
  ],

  cmd = "./build.sh",
  build_args = {
    include version,
    include pico_sdk_version,
  },

  outputs = {
    bins = { glob = "usr/bin/picotool" } | OutputBin,
    cmake_data = { glob = "usr/lib/cmake/picotool/*.cmake" } | OutputData,
    share = { glob = "usr/share/picotool/**", allow_executable = true } | OutputData,
  },

  tests = {
    smoketest = standaloneTest "/bin/picotool version",
  },

  attrs = {
    upstream_version = version,
    license_spdx = "BSD-3-Clause",
    source_provenance = {
      category = 'GithubRepo,
      owner = "raspberrypi",
      repo = "picotool",
    },
  },
} | BuildSpec
