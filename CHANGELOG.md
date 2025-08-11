# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2025-08-11

### Added
- Initial release of Possinote Ruby SDK
- **SMS Operations**:
  - Send single SMS messages
  - Send bulk SMS messages
  - Schedule single SMS messages
  - Schedule bulk SMS messages
  - Get SMS history
  - Get scheduled SMS messages
  - Cancel scheduled SMS messages
- **Email Operations**:
  - Send single emails
  - Send bulk emails
  - Get email history
- **Scheduling Operations**:
  - Schedule single emails
  - Schedule bulk emails
  - Schedule multiple individual emails
  - Get scheduled emails
  - Cancel scheduled emails
- **Error Handling**:
  - AuthenticationError for invalid API keys
  - PaymentRequiredError for insufficient credits
  - RateLimitError for rate limit exceeded
  - ValidationError for invalid request data
  - APIError for other API errors
- **Features**:
  - Comprehensive API coverage
  - Type-safe method signatures
  - Automatic error handling
  - Response parsing
  - HTTParty integration
  - JSON serialization/deserialization

### Technical Details
- Built with Ruby >= 2.6.0
- Uses HTTParty for HTTP requests
- JSON gem for data serialization
- Comprehensive test coverage
- Full API documentation
- MIT License

### Breaking Changes
- None (initial release)

### Migration Guide
- N/A (initial release)

## [Unreleased]

### Planned Features
- Webhook support
- Rate limiting utilities
- Retry mechanisms
- Logging improvements
- Performance optimizations
