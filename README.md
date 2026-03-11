﻿# SSBC Extension

A collection of Aseprite scripts and tools designed to streamline the SSBC workflow, focusing on palette management and indexing.

## Overview

The **SSBC Extension** provides automated and manual tools within Aseprite to ensure consistent palette usage and sprite indexing. It adds a top-level menu to Aseprite for easy access to its core functions.

### Key Features:
- **Palette Syncing**: Manually synchronize the sprite's palette.
- **Indexing Management**: Reindex sprites to maintain consistency.
- **Error Checking**: Scan for palette-related errors in your active sprite.

## Requirements

- **Aseprite**: v1.2.10+ (Recommended latest version for best extension support).
- **Platform**: Windows, macOS, or Linux.

## Installation

1. Download the extension folder.
2. Open Aseprite.
3. Go to **Edit > Preferences > Extensions**.
4. Click **Add Extension** and select the folder or a compressed `.aseprite-extension` package.
5. Alternatively, copy this folder into your Aseprite extensions directory:
    - **Windows**: `%AppData%\Aseprite\extensions\ssbc`
    - **macOS/Linux**: Check Aseprite documentation for the user data folder.

## Usage
Once installed, a new menu labeled **SSBC** will appear in the Aseprite menu bar (usually under the `File > Scripts` group or as a top-level item depending on your Aseprite version).

### Available Commands:
- **Sync Palette**: Triggers the palette synchronization logic from `palette-syncer.lua`. Reads palette.png from the fighter or matching fighterPrePal folder.
- **Apply Indexing**: Runs the indexing process from `indexer.lua`. Reads palette.png from the fighter or matching fighterPrePal folder.
- **Palette Error Check**: Performs a check for common palette inconsistencies using `error-checker.lua`. Reads palette.png from the containing folder.

## Project Structure

- `main.lua`: The entry point for the extension. Initializes the menu and commands.
- `package.json`: Metadata for the extension, including version, author, and entry points.
- `modules/`: Contains the core logic for the extension.
    - `palette-syncer.lua`: Logic for synchronizing palettes.
    - `indexer.lua`: Logic for reindexing sprite data.
    - `error-checker.lua`: Logic for detecting palette errors.
    - `utils.lua`: Shared utility functions.
- `apply-palette.lua`: Script for applying specific palettes to sprites.
- `__pref.lua`: Storage for user preferences/settings.

## Configuration & Scripts

The extension is defined by `package.json`.
- **Entry Point**: `main.lua`
- **Category**: Scripts


## License

This project is licensed under **CC-BY-4.0**. See `package.json` for more details.

---
**Author**: Alexander Posipanko ([posipankoaj@gmail.com](mailto:posipankoaj@gmail.com))
**GitHub**: [https://github.com/aposi324](https://github.com/aposi324)