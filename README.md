
# ARM64 Cross-Compilation and Shared Library

## Overview

This project demonstrates cross-compilation of a C application for a 64-bit ARM Linux target using an AArch64 GNU cross-compiler.

The application uses a custom shared library (`libmessage.so`) that contains the implementation of the `print_message()` function.

The project demonstrates object-file generation, shared-library creation, dynamic linking, ELF inspection, and build automation using GNU Make.

## Project Architecture

- Development host: Ubuntu on WSL (x86-64)
- Target architecture: AArch64 (ARM64)
- Target platform: Raspberry Pi 4 running 64-bit Linux
- Compiler: `aarch64-linux-gnu-gcc`
- Build system: GNU Make

## Project Structure

```text
.
├── src/
│   ├── main.c
│   ├── message.c
│   └── message.h
├── Makefile
├── README.md
├── .gitignore
└── build.log
```

## Prerequisites

Install the required compiler and build tools:

```bash
sudo apt update
sudo apt install build-essential make \
    gcc-aarch64-linux-gnu \
    binutils-aarch64-linux-gnu \
    libc6-dev-arm64-cross
```

## Build Instructions

Clone the repository:

```bash
git clone https://github.com/SHREESUBI-28/arm64-cross-compile-shared-library.git
cd arm64-cross-compile-shared-library
```

Build the project:

```bash
make
```

Clean generated files:

```bash
make clean
```

## Build Process

1. Compile `main.c` into `main.o`.
2. Compile `message.c` into position-independent object code using `-fPIC`.
3. Create the shared library `libmessage.so`.
4. Link the main object file against the shared library.
5. Embed `$ORIGIN` as the runtime library search path.

## ELF Verification

Check the executable and shared-library architectures:

```bash
file hello libmessage.so
```

Inspect dynamic dependencies and runtime search path:

```bash
aarch64-linux-gnu-readelf -d hello
```

Inspect the function symbols:

```bash
aarch64-linux-gnu-readelf -Ws main.o
aarch64-linux-gnu-readelf -Ws libmessage.so
```

## Dynamic Linking

The executable dynamically depends on `libmessage.so` and `libc.so.6`.

The `$ORIGIN` RUNPATH allows the runtime loader to search for the shared library in the executable's directory.

## Build Log

`build.log` contains the compiler version and output from a clean automated build.

## Note

The generated executable targets AArch64 Linux. It cannot normally be executed directly on an x86-64 development host without an ARM64 execution environment or emulator.
