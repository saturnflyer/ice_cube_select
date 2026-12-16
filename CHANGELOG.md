# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](http://keepachangelog.com/)
and this project adheres to [Semantic Versioning](http://semver.org/).

## [4.0.6] - Unreleased

### Fixed

- `IceCubeSelect.dirty_hash_to_rule` no longer passes `quirks_mode` to `JSON.parse`. json 3 removed the option and raised `ArgumentError: unknown keyword: quirks_mode` for any rule submitted as a JSON string. json 2 already ignored it, so behaviour there is unchanged.

## [4.0.5] - 2026-07-16

### Fixed

- Anchored monthly dialog: style the day-offsets grid so it renders as a wrapping grid of selectable cells matching the weekly day picker. (26ebe4c)
