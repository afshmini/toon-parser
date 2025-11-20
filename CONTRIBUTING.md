# Contributing to ToonParser

Thank you for your interest in contributing to ToonParser! This document provides guidelines and instructions for contributing.

## How to Contribute

### Reporting Bugs

If you find a bug, please open an issue on GitHub with:

- A clear, descriptive title
- Steps to reproduce the issue
- Expected behavior
- Actual behavior
- Ruby version and gem version
- Any relevant code examples

### Suggesting Features

Feature suggestions are welcome! Please open an issue with:

- A clear description of the feature
- Use cases and examples
- Any potential implementation ideas

### Pull Requests

1. **Fork the repository** and create your branch from `main`
2. **Make your changes** following the coding standards
3. **Add tests** for new functionality
4. **Ensure all tests pass** (`bundle exec rspec`)
5. **Update documentation** if needed
6. **Submit a pull request** with a clear description

## Development Setup

```bash
# Clone your fork
git clone https://github.com/YOUR_USERNAME/toon-parser.git
cd toon-parser

# Install dependencies
bundle install

# Run tests
bundle exec rspec

# Run linter
bundle exec rubocop
```

## Coding Standards

- Follow Ruby style guidelines
- Write tests for new features
- Keep code simple and readable
- Add documentation for public methods
- Use meaningful variable and method names

## Testing

- Write tests for all new features
- Ensure existing tests still pass
- Aim for good test coverage
- Test edge cases

## Documentation

- Update README.md for user-facing changes
- Add code comments for complex logic
- Update examples if API changes
- Keep CHANGELOG.md updated

## Questions?

Feel free to open an issue for any questions about contributing!

