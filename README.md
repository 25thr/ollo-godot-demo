# Godot 4: Ollo SDK Camera Demo

This is a basic Godot 4 demo showing how to use the Ollo SDK with its **internal camera capture** (e.g., via OpenCV).

The SDK handles video input and blink detection automatically. This example is ideal for quick integration or standalone setups where camera control is not required from the engine.

## Features

- Uses internal camera access
- Connects blink detection signal to scene logic
- Updates a 3D material and label on blink event

## Requirements

To run the **Godot 4.x demo**, ensure the following dependencies are present:

- Godot 4.x
- Ollo SDK binaries
- OpenCV support within the SDK (bundled)

These are provided via the release archive: **`ollo-godot-windows-x86_64-v0.9.5.zip`** (e.g. windows)

Extract the contents and ensure the following files are placed in your project directory (typically under `bin/` or the project root):

| File                                    | Description                                      |
| --------------------------------------- | ------------------------------------------------ |
| `blinkd.dll`                            | Core Blink SDK runtime                           |
| `blinkd.gdextension`                    | Godot GDExtension config file                    |
| `blinkd_gdnative_bridge.dll`            | Bridge DLL exposing signals and methods to Godot |
| `opencv_core4120.dll`                   | OpenCV runtime (core module)                     |
| `opencv_imgproc4120.dll`                | OpenCV image processing                          |
| `opencv_imgcodecs4120.dll`              | OpenCV image codecs                              |
| `opencv_videoio4120.dll`                | OpenCV video I/O (used by internal camera mode)  |

## How it works

- `BlinkdGDNativeBridge` is initialized and started
- The SDK opens the camera internally
- Blink events are polled each frame
- Blink count and timestamp are displayed in the UI
- A 3D object briefly flashes on blink detection

## Overview

- `blinkd.gd`: Initializes and runs the Ollo SDK **(autoload)**
- `Demo.tscn`: The main scene with 3D mesh and UI
- `demo.gd`: Reacts to blink events and updates visuals

> The `blinkd.gd` script is autoloaded as a global singleton to manage the SDK lifecycle.

## Run

1. Open the project in Godot 4
2. Run the `Demo.tscn` scene
3. Ensure your webcam is not in use by other apps (configurable via `camera_index`)
