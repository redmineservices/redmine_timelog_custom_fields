# frozen_string_literal: true

module RedmineTimelogCustomFields
  module Patches
    module ProjectsHelperPatch
      def project_settings_tabs
        tabs = super
        if @project && User.current.allowed_to?(:manage_timelog_custom_fields, @project)
          tabs << {
            name: 'timelog_custom_fields',
            action: :manage,
            partial: 'projects/settings/timelog_custom_fields',
            label: :label_timelog_custom_field_plural
          }
        end
        tabs
      end
    end
  end
end
