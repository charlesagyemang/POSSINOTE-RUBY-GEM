# Ruby SDK Deployment Guide

This guide will help you deploy the Possinote Ruby SDK to RubyGems.

## Prerequisites

1. **RubyGems Account**: Create an account at [rubygems.org](https://rubygems.org)
2. **API Key**: Get your RubyGems API key from your account settings
3. **GitHub Account**: For hosting the source code

## Step 1: Prepare the Repository

### 1.1 Create GitHub Repository

Create a new repository on GitHub:
- Repository name: `possinote-ruby`
- Description: "Official Ruby SDK for PossiNote API"
- Make it public
- Add MIT License
- Add README.md

### 1.2 Clone and Setup

```bash
git clone https://github.com/yourusername/possinote-ruby.git
cd possinote-ruby
```

### 1.3 Copy SDK Files

Copy all files from `sdk/ruby/` to the repository root:

```bash
# Copy all SDK files
cp -r /path/to/possi_notify_ui/sdk/ruby/* .
```

### 1.4 Update Repository URLs

Edit `possinote.gemspec` to update repository URLs:

```ruby
spec.homepage      = "https://github.com/yourusername/possinote-ruby"
spec.metadata = {
  "source_code_uri" => "https://github.com/yourusername/possinote-ruby",
  "changelog_uri" => "https://github.com/yourusername/possinote-ruby/blob/main/CHANGELOG.md",
  "bug_tracker_uri" => "https://github.com/yourusername/possinote-ruby/issues"
}
```

## Step 2: Test the Gem Locally

### 2.1 Build the Gem

```bash
gem build possinote.gemspec
```

This will create `possinote-1.0.0.gem`

### 2.2 Install Locally

```bash
gem install ./possinote-1.0.0.gem
```

### 2.3 Test Installation

```bash
irb
```

```ruby
require 'possinote'
client = Possinote::Client.new(api_key: 'test_key')
puts "SDK loaded successfully!"
```

## Step 3: Deploy to RubyGems

### 3.1 Login to RubyGems

```bash
gem push --key your_api_key_name
```

Or set up credentials:

```bash
gem login
# Enter your RubyGems username and password
```

### 3.2 Push the Gem

```bash
gem push possinote-1.0.0.gem
```

### 3.3 Verify Deployment

Visit [https://rubygems.org/gems/possinote](https://rubygems.org/gems/possinote) to verify the gem is published.

## Step 4: Update Documentation

### 4.1 Update README.md

Ensure the README.md contains:
- Installation instructions
- Quick start guide
- API reference
- Error handling examples
- Support information

### 4.2 Create CHANGELOG.md

```markdown
# Changelog

All notable changes to this project will be documented in this file.

## [1.0.0] - 2025-08-11

### Added
- Initial release
- SMS sending and scheduling
- Email sending and scheduling
- Comprehensive error handling
- Full API coverage
```

## Step 5: Continuous Integration (Optional)

### 5.1 GitHub Actions

Create `.github/workflows/release.yml`:

```yaml
name: Release

on:
  push:
    tags:
      - 'v*'

jobs:
  release:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: ruby/setup-ruby@v1
        with:
          ruby-version: 3.0
      - run: gem build possinote.gemspec
      - run: gem push possinote-*.gem
        env:
          RUBYGEMS_API_KEY: ${{ secrets.RUBYGEMS_API_KEY }}
```

### 5.2 Set Repository Secret

Add `RUBYGEMS_API_KEY` secret in your GitHub repository settings.

## Step 6: Version Management

### 6.1 Update Version

To release a new version:

1. Update version in `lib/possinote.rb`:
   ```ruby
   VERSION = '1.0.1'
   ```

2. Update version in `possinote.gemspec`:
   ```ruby
   spec.version = "1.0.1"
   ```

3. Create git tag:
   ```bash
   git tag v1.0.1
   git push origin v1.0.1
   ```

### 6.2 Release Process

```bash
# Update version numbers
# Build gem
gem build possinote.gemspec

# Test locally
gem install ./possinote-1.0.1.gem

# Push to RubyGems
gem push possinote-1.0.1.gem

# Push to GitHub
git add .
git commit -m "Release v1.0.1"
git tag v1.0.1
git push origin main
git push origin v1.0.1
```

## Troubleshooting

### Common Issues

1. **Authentication Error**: Ensure your RubyGems API key is correct
2. **Version Conflict**: Check if the version already exists on RubyGems
3. **Build Error**: Verify all dependencies are properly specified in gemspec

### Support

For deployment issues:
- Check RubyGems documentation: https://guides.rubygems.org/
- Contact support: support@possitech.net

## Next Steps

After successful deployment:

1. **Announce Release**: Share on social media and developer communities
2. **Monitor Usage**: Track downloads and issues on RubyGems
3. **Gather Feedback**: Encourage users to report issues and request features
4. **Plan Updates**: Schedule regular maintenance and feature updates
