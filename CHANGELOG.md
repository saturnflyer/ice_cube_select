# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](http://keepachangelog.com/)
and this project adheres to [Semantic Versioning](http://semver.org/).

## [4.0.7] - 2026-12-16

### Fixed

- The select no longer raises FrozenError when the current rule is a plain hourly, daily or yearly rule that is not among the default schedules. (73f2838)

## [4.0.6] - 2026-12-16

### Fixed

- `IceCubeSelect.dirty_hash_to_rule` no longer passes `quirks_mode` to `JSON.parse`. json 3 removed the option and raised `ArgumentError: unknown keyword: quirks_mode` for any rule submitted as a JSON string. json 2 already ignored it, so behaviour there is unchanged.
