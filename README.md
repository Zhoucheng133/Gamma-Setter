# Gamma Setter

## Intro

<img src="assets/icon.png" width="100px">

![License](https://img.shields.io/badge/License-MIT-dark_green)

Gamma Setter is a simple app for adjusting your monitor's gamma.  
The core module is written in Rust and available [HERE](https://github.com/Zhoucheng133/Gamma-Setter-Core).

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
  - `Ctrl + →` to increase the gamma.
  - `Ctrl + ←` to decrease the gamma.
- One click to reset the gamma.
- Auto reset the gamma when closed.

## Build on Your PC

You should install Rust and Flutter on your PC.

1. Build the core module following the instructions in [Gamma-Setter-Core](https://github.com/Zhoucheng133/Gamma-Setter-Core).
2. Build the app with the command `flutter build windows`.
3. Copy the core module to the output directory and rename it to `core.dll`.