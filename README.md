# GameMaker-Lazarus

An open-source 1:1 Lazarus (Free Pascal / LCL) reconstruction of the classic **GameMaker 8.1** IDE, aiming to faithfully reproduce its original architecture, UI layout, resource formats, and editing workflows.

![GameMaker-Lazarus Screenshot](docs/screenshot.jpg)

## Project Structure

- `Game_Maker.lpr` / `Game_Maker.lpi` — Lazarus project entry point and build configuration (`Debug` and `Release` modes).
- `src/` — Pascal source units (`.pas`) and LCL form definitions (`.lfm`).
- `runtime/` — Runtime assets required by the IDE (`lib/`, `extensions/`, `tutorials/`, `html/`, `rundata`, `dxdata`, `fnames`, `snippets.txt`, `Game_Maker.chm`, etc.), automatically synced to `build/bin/` after compilation.
  - `runtime/rundata` is provided by the open-source runner implementation [Runner-Lazarus](https://github.com/GameMaker-Reconstruction/Runner-Lazarus).
- `build/` — Generated build outputs (`build/bin/Game_Maker.exe` and `build/lib/`).

## Building

### Requirements

- Windows (32-bit target: `i386-win32`)
- [Lazarus](https://www.lazarus-ide.org/) (tested with Lazarus 4.8 / FPC 3.2.2) with the standard `LCL` and `Printer4Lazarus` packages

### Build via CLI

```powershell
# Release build
lazbuild --bm=Release Game_Maker.lpi

# Debug build
lazbuild --bm=Debug Game_Maker.lpi
```

You can also open `Game_Maker.lpi` directly in the Lazarus IDE and build the `Debug` or `Release` mode. The compiled executable and synced runtime files will be placed in `build/bin/`.
