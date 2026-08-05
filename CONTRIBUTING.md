# Contributing

Bug reports and pull requests are welcome.

## Development

1. Install a supported Redmine version.
2. Clone this repository into `plugins/redmine_timelog_custom_fields`.
3. Configure the Redmine test database.
4. Run the migrations and tests:

```sh
RAILS_ENV=test bundle exec rake redmine:plugins:migrate NAME=redmine_timelog_custom_fields
RAILS_ENV=test bundle exec rake redmine:plugins:test NAME=redmine_timelog_custom_fields
```

Use [Conventional Commits](https://www.conventionalcommits.org/) for commit
messages, for example `fix(model): preserve global custom fields`.

Please include tests for behavior changes and keep compatibility with every
Redmine version listed in the README.
