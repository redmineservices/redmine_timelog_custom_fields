# Redmine Timelog Custom Fields

[![Tests](https://github.com/redmineservices/redmine_timelog_custom_fields/actions/workflows/test.yml/badge.svg?branch=main)](https://github.com/redmineservices/redmine_timelog_custom_fields/actions/workflows/test.yml)
[![Release](https://img.shields.io/github/v/release/redmineservices/redmine_timelog_custom_fields)](https://github.com/redmineservices/redmine_timelog_custom_fields/releases/latest)
![Redmine](https://img.shields.io/badge/Redmine-5.x%20%7C%206.x-B32024)
![Ruby](https://img.shields.io/badge/Ruby-3.1--3.3-CC342D?logo=ruby&logoColor=white)
[![License](https://img.shields.io/github/license/redmineservices/redmine_timelog_custom_fields)](LICENSE)

`redmine_timelog_custom_fields` lets project administrators select which time
entry custom fields are available in each project. Custom fields configured by
the Redmine administrator for all projects remain available automatically.

The selected fields are also added to the default columns of project-level
spent-time reports. Explicit column selections made by a user are respected.

## Compatibility

| Plugin | Redmine | Rails |
| --- | --- | --- |
| 2.0.x | 5.0.x, 5.1.x | 6.1 |
| 2.0.x | 6.0.x, 6.1.x | 7.2 |

The CI matrix covers Redmine 5.0.14, 5.1.13, 6.0.10 and 6.1.3. Redmine 5.x
is supported by this plugin even though it is no longer maintained upstream.

## Installation

From the Redmine directory:

```sh
cd plugins
git clone https://github.com/redmineservices/redmine_timelog_custom_fields.git
cd ..
bundle exec rake redmine:plugins:migrate NAME=redmine_timelog_custom_fields RAILS_ENV=production
```

Restart Redmine after installing the plugin.

## Upgrade from 1.x

Back up the database, replace the plugin files and run:

```sh
bundle exec rake redmine:plugins:migrate NAME=redmine_timelog_custom_fields RAILS_ENV=production
```

Version 2.0 removes historical customer-specific behavior from the public
plugin. It does not remove the legacy `done_ratio` or `progress` database
columns that a previous private migration may have added to `time_entries`.

## Usage

1. Create one or more time entry custom fields in Redmine administration.
2. Open a project and go to **Settings → Time entry custom fields**.
3. Select the additional fields that should be available in the project.
4. Save the configuration.

The **Manage time entry custom fields** permission controls who can change the
configuration. Grant it to the appropriate project roles.

## Uninstallation

Back up the database, then run:

```sh
bundle exec rake redmine:plugins:migrate NAME=redmine_timelog_custom_fields VERSION=0 RAILS_ENV=production
```

Remove the plugin directory and restart Redmine.

## Development and testing

See [CONTRIBUTING.md](CONTRIBUTING.md). Bug reports and pull requests are
welcome on GitHub.

## License

Copyright © 2014-2026 Redmine Services.

This project is licensed under the GNU General Public License v3.0 or later.
See [LICENSE](LICENSE).


## Redmine Services

[View the screenshot and usage example](https://www.redmineservices.com/en/plugins/timelog-custom-fields.html). For help with adapting time tracking to your reporting needs, [contact Redmine Services](https://www.redmineservices.com/en/plugins/timelog-custom-fields.html#contact).
