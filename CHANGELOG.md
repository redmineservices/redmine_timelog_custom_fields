# Changelog

All notable changes to this project are documented in this file.

## [2.0.0] - 2026-08-05

### Added

- Support for Redmine 5.0, 5.1, 6.0 and 6.1.
- Spanish, French and English project-settings translations.
- Automated compatibility tests for every supported Redmine branch.
- Model, integration and controller test coverage.
- Cleanup associations for deleted projects and custom fields.

### Changed

- Global time entry custom fields are always available.
- Project selections are appended to default spent-time report columns.
- Routes, controller parameters, migrations and plugin metadata were
  modernized.
- Project updates are transactional and validate every custom field.

### Removed

- Customer-specific tracker and custom-field IDs.
- The unrelated migration that added `done_ratio` and `progress` to time
  entries. Existing columns are preserved during upgrades.

## [1.0.1]

- Previous Redmine 2.5+ release.
