# frozen_string_literal: true

class CreateTimelogCustomFieldsProjects < ActiveRecord::Migration[6.1]
  INDEX_NAME = 'index_timelog_projects_on_custom_field_id_and_project_id'

  def up
    create_table :timelog_custom_fields_projects, id: false do |t|
      t.integer :custom_field_id, null: false
      t.integer :project_id, null: false
    end

    add_index :timelog_custom_fields_projects,
              [:custom_field_id, :project_id],
              name: INDEX_NAME,
              unique: true
  end

  def down
    drop_table :timelog_custom_fields_projects
  end
end
