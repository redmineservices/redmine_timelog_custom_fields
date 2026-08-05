# frozen_string_literal: true

module RedmineTimelogCustomFields
  module Patches
    module TimeEntryPatch
      def available_custom_fields
        configured_ids = TimelogCustomFieldsProject.configured_custom_field_ids(project)
        super.select { |custom_field| custom_field.is_for_all? || configured_ids.include?(custom_field.id) }
      end
    end
  end
end
