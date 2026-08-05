# frozen_string_literal: true

module RedmineTimelogCustomFields
  module Patches
    module TimeEntryQueryPatch
      def build_from_params(params, options = {})
        super
        return self unless project && params[:c].blank?

        extra_columns = TimelogCustomFieldsProject.configured_custom_field_ids(project)
                                                       .map { |id| "cf_#{id}" }
        self.column_names = Array(column_names || default_columns_names) | extra_columns if extra_columns.any?
        self
      end
    end
  end
end
