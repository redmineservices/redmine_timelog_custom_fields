# frozen_string_literal: true

class AddTimelogCustomFieldsProjectIndex < ActiveRecord::Migration[6.1]
  INDEX_NAME = 'index_timelog_custom_fields_projects_on_project_id'

  def up
    return if index_exists?(:timelog_custom_fields_projects, :project_id, name: INDEX_NAME)

    add_index :timelog_custom_fields_projects, :project_id, name: INDEX_NAME
  end

  def down
    return unless index_exists?(:timelog_custom_fields_projects, :project_id, name: INDEX_NAME)

    remove_index :timelog_custom_fields_projects, name: INDEX_NAME
  end
end
