# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.1.0] - 2024-01-XX

### Added
- Initial release of ToonParser gem
- Core parsing functionality for TOON format
- Serialization of Ruby objects to TOON format
- File operations (`parse_file`, `serialize_to_file`)
- Rails integration with Railtie
- Controller helpers for TOON responses
- Automatic MIME type registration (`application/toon`)
- Parameter parser for TOON request bodies
- API client helpers for TOON-formatted HTTP requests
- Support for nested objects
- Support for arrays of objects with schemas
- Support for simple arrays
- Type inference for numbers, booleans, and null values
- Comprehensive test suite
- Documentation and examples

### Features
- Parse TOON strings to Ruby objects (Hash/Array)
- Serialize Ruby objects to TOON format
- Rails controller integration with `render toon: data`
- Automatic request body parsing for TOON format
- HTTP client for TOON APIs
- Round-trip conversion support

[Unreleased]: https://github.com/afshmini/toon-parser/compare/v0.1.0...HEAD
[0.1.0]: https://github.com/afshmini/toon-parser/releases/tag/v0.1.0

