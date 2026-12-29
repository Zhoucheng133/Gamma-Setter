# Gamma Setter

## Intro

<img src="assets/icon.png" width="100px">

![License](https://img.shields.io/badge/License-MIT-dark_green)

Gamma Setter is a simple app for adjusting your monitor's gamma.  
The core module is written in Rust and available [HERE](https://github.com/Zhoucheng133/Gamma-Setter-Core).  
OSD module is written in Go and available [HERE](https://github.com/Zhoucheng133/Windows-OSD). 

Inspired by [HotKey-Gamma](https://github.com/wasupandceacar/HotKey-Gamma).  
Supports Windows only.

## Screenshot

<img src="demo/demo.png" width="300px">

## Features

> [!TIP]
> Lower gamma: low contrast, seems lighter  
> Higher gamma: high contrast, seems darker  
> 0: default

- Use the slider to adjust the gamma.
- Use hotkeys to adjust the gamma. (In app)
  - `Ctrl + Alt + →` to increase the gamma.
  - `Ctrl + Alt + ←` to decrease the gamma.
  - `Ctrl + Alt + ↓` to reset the gamma.
- One click to reset the gamma.
- Auto reset the gamma when closed.

## Build on Your PC

Install Rust, Go, a C compiler for cgo (such as MinGW-w64 GCC), and Flutter.

1. Initialize the submodules with `git submodule update --init --recursive`.
2. Run `.\build_modules.cmd` from the project root to build both modules and replace `windows/core.dll` and `windows/osd.dll`.
3. Build the app with `flutter build windows`.
