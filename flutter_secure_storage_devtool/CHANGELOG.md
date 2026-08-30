# Changelog

## 0.3.8

* **FIXED:** Broadened `flutter_secure_storage` compatibility to support both
  10.3.1 and 11.x, allowing applications whose other dependencies still
  require 10.x to use the latest DevTools extension.

## 0.3.7

* **NEW:** Added a case-insensitive key filter to the All Data tab.
* **FIXED:** Changed the All Data tab count to show the number of stored keys
  instead of the snapshot history length, which is capped at 50.
* **IMPROVED:** Upgraded `flutter_secure_storage` to 11.0.0 and
  `cupertino_icons` to 1.0.9.

## 0.3.6

* **FIXED:** Prevented the DevTools extension from crashing with a
  `TabAlignment.start` assertion on current Flutter versions by making the main
  tab bar scrollable.

## 0.3.5

* **IMPROVED:** Updated all direct dependencies to their latest stable versions.
* **IMPROVED:** Added WASM-compatible web device detection while preserving
  detailed native device information.
* **FIXED:** Raised dependency lower bounds to match the APIs used by the
  package and pass downgrade analysis.

## 0.3.4

* Upgraded to support flutter_lints 6.0.0 as dev extension

## 0.3.3
- Upgraded to support device_info_plus version 12.0.0

## 0.3.2

* **IMPROVED:** Removed verbose debug output
  - Removed all `developer.log()` statements throughout the library

## 0.3.1

* **IMPROVED:** Updated repository references
  - Renamed GitHub repository to `flutter_secure_storage_devtool` for consistency
  - Updated all package URLs and documentation links
  - Fixed screenshot links in README to point to new repository location

## 0.3.0

* **NEW:** Added Web and WASM platform compatibility
  - Implemented conditional imports to support Web and WASM compilation
  - Added platform-specific implementations for secure cross-platform operation
  - Package now supports all Flutter platforms: iOS, Android, Web, Windows, macOS, Linux
* **IMPROVED:** Updated dependencies for better compatibility
  - Updated `flutter_secure_storage` to `^9.2.0` for listener functionality support
  - Updated `devtools_extensions` to `^0.4.0` for latest DevTools features
  - Fixed lower bound dependency compatibility issues
* **IMPROVED:** Enhanced pub.dev scoring
  - Resolved platform support issues that were affecting pub.dev scoring
  - Fixed dependency constraint lower bounds compatibility
  - Improved package maintainability and cross-platform support

## 0.2.0

* **NEW:** Added JSON value expansion and formatting
  - Automatic JSON detection for values
  - Clickable expansion for JSON values with proper indentation
  - Copy formatted JSON to clipboard functionality
  - Dark mode support with black background for JSON display
* **NEW:** Added "Fetch All" button in app bar for manual data refresh
* **NEW:** Added indexed updates with operation type indicators
  - Sequential numbering for updates starting from #1
  - Visual operation type indicators (UPDATED, DELETED, CLEARED) with icons and colors
  - Enhanced update record display with operation context
* **NEW:** Added key rename functionality
  - Rename storage keys while preserving values
  - Two-step operation: delete old key → create new key with same value
  - Input validation and user-friendly dialogs
  - Purple-themed UI for rename operations
* **IMPROVED:** Enhanced UI with better visual hierarchy and color coding
* **IMPROVED:** Fixed deprecated `withOpacity` usage for better Flutter compatibility

## 0.1.1

* Fixed publishing error

## 0.1.0

* Initial release
* Added support for viewing Flutter Secure Storage values in real-time
* Added device grouping
* Added settings for customizing the display
* Added support for filtering null values
* Added support for showing newest entries on top
* Added support for clearing data on reload
