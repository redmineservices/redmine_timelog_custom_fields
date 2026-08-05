# frozen_string_literal: true

module RedmineTimelogCustomFields
  module Patches
    module ProjectPatch
      def self.included(base)
        base.has_many :timelog_custom_fields_projects,
                      dependent: :delete_all,
                      inverse_of: :project
      end
    end
  end
end
