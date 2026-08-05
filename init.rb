# frozen_string_literal: true

require 'redmine'

require_relative 'lib/redmine_timelog_custom_fields/patches/custom_field_patch'
require_relative 'lib/redmine_timelog_custom_fields/patches/projects_helper_patch'
require_relative 'lib/redmine_timelog_custom_fields/patches/project_patch'
require_relative 'lib/redmine_timelog_custom_fields/patches/time_entry_patch'
require_relative 'lib/redmine_timelog_custom_fields/patches/time_entry_query_patch'

unless CustomField.include?(RedmineTimelogCustomFields::Patches::CustomFieldPatch)
  CustomField.include(RedmineTimelogCustomFields::Patches::CustomFieldPatch)
end
unless ProjectsHelper.include?(RedmineTimelogCustomFields::Patches::ProjectsHelperPatch)
  ProjectsHelper.prepend(RedmineTimelogCustomFields::Patches::ProjectsHelperPatch)
end
unless Project.include?(RedmineTimelogCustomFields::Patches::ProjectPatch)
  Project.include(RedmineTimelogCustomFields::Patches::ProjectPatch)
end
unless TimeEntry.include?(RedmineTimelogCustomFields::Patches::TimeEntryPatch)
  TimeEntry.prepend(RedmineTimelogCustomFields::Patches::TimeEntryPatch)
end
unless TimeEntryQuery.include?(RedmineTimelogCustomFields::Patches::TimeEntryQueryPatch)
  TimeEntryQuery.prepend(RedmineTimelogCustomFields::Patches::TimeEntryQueryPatch)
end

Redmine::Plugin.register :redmine_timelog_custom_fields do
  name        'Redmine Timelog Custom Fields'
  author      'Redmine Services'
  description 'Selects the time-entry custom fields available in each project.'
  version     '2.0.0'
  url         'https://github.com/redmineservices/redmine_timelog_custom_fields'
  author_url  'https://github.com/redmineservices'

  requires_redmine version: '5.0'..'6.1'

  permission :manage_timelog_custom_fields,
             { timelog_custom_fields: [:update] },
             require: :member
end
