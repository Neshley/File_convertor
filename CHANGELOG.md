# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2026-06-27

### Added
- Initial release of **Nexus Converter**.
- Core conversion pipelines: PDF-to-Text and Video-to-Audio extraction.
- High-performance math acceleration utilizing `numba` and `llvmlite`.
- Windows Installer (`.exe`) generated via NSIS for a seamless installation experience.
- Automated shortcut creation (Desktop and Start Menu).
- Integrated `psutil` and `tqdm` for system monitoring and process feedback.

### Fixed
- Resolved dependency pathing issues for bundled Python libraries.
- Standardized UI branding assets (Icon and Sidebar Bitmap).

---

## [Future Roadmap]

### Planned
- **Batch Processing:** Support for drag-and-drop folder conversion.
- **UI Refresh:** Modern dashboard-style interface.
- **History:** SQLite integration to track past conversion logs.
- **Cloud:** Direct cloud upload integration for converted files.