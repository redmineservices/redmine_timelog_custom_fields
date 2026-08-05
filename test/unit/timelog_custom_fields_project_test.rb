# frozen_string_literal: true

require File.expand_path('../test_helper', __dir__)

class TimelogCustomFieldsProjectTest < ActiveSupport::TestCase
  fixtures :all

  setup do
    TimelogCustomFieldsProject.delete_all
    @project = Project.find(1)
    @custom_field = TimeEntryCustomField.find(10)
    @custom_field.update_column(:is_for_all, false)
  end

  test 'stores one project selection per custom field' do
    TimelogCustomFieldsProject.create!(project: @project, custom_field: @custom_field)
    duplicate = TimelogCustomFieldsProject.new(project: @project, custom_field: @custom_field)

    assert_not duplicate.valid?
    assert duplicate.errors[:custom_field_id].any?
  end

  test 'rejects custom fields for other record types' do
    selection = TimelogCustomFieldsProject.new(
      project: @project,
      custom_field: IssueCustomField.find(1)
    )

    assert_not selection.valid?
    assert selection.errors[:custom_field].any?
  end

  test 'rejects fields already configured for every project' do
    @custom_field.update_column(:is_for_all, true)
    selection = TimelogCustomFieldsProject.new(project: @project, custom_field: @custom_field)

    assert_not selection.valid?
    assert selection.errors[:custom_field].any?
  end

  test 'time entries expose global and project-selected fields' do
    global_field = TimeEntryCustomField.create!(
      name: 'Global timelog field',
      field_format: 'string',
      is_for_all: true
    )
    time_entry = TimeEntry.new(project: @project)

    assert_includes time_entry.available_custom_fields, global_field
    assert_not_includes time_entry.available_custom_fields, @custom_field

    TimelogCustomFieldsProject.create!(project: @project, custom_field: @custom_field)

    assert_includes time_entry.available_custom_fields, @custom_field
  end

  test 'project deletion removes its selections' do
    project = Project.create!(name: 'Temporary timelog project', identifier: 'temporary-timelog-project')
    TimelogCustomFieldsProject.create!(project: project, custom_field: @custom_field)

    project.destroy!

    assert_empty TimelogCustomFieldsProject.where(project_id: project.id)
  end

  test 'selected fields are added to default report columns' do
    TimelogCustomFieldsProject.create!(project: @project, custom_field: @custom_field)
    query = TimeEntryQuery.new(project: @project)

    query.build_from_params({})

    assert_includes query.column_names.map(&:to_s), "cf_#{@custom_field.id}"
  end

  test 'an explicit report column selection is respected' do
    TimelogCustomFieldsProject.create!(project: @project, custom_field: @custom_field)
    query = TimeEntryQuery.new(project: @project)

    query.build_from_params(c: ['hours'])

    assert_not_includes query.column_names.map(&:to_s), "cf_#{@custom_field.id}"
  end
end
