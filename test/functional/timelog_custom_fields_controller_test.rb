# frozen_string_literal: true

require File.expand_path('../test_helper', __dir__)

class TimelogCustomFieldsControllerTest < ActionController::TestCase
  fixtures :all

  setup do
    TimelogCustomFieldsProject.delete_all
    Role.find(1).add_permission! :manage_timelog_custom_fields
    @request.session[:user_id] = 2
    @project = Project.find(1)
    @custom_field = TimeEntryCustomField.find(10)
    @custom_field.update_column(:is_for_all, false)
  end

  test 'updates the project custom fields' do
    patch :update, params: {
      project_id: @project.id,
      project: { timelog_custom_field_ids: [@custom_field.id] }
    }

    assert_redirected_to settings_project_path(@project, tab: 'timelog_custom_fields')
    assert TimelogCustomFieldsProject.exists?(project: @project, custom_field: @custom_field)
  end

  test 'replaces the previous selection' do
    TimelogCustomFieldsProject.create!(project: @project, custom_field: @custom_field)

    patch :update, params: { project_id: @project.id, project: { timelog_custom_field_ids: [] } }

    assert_redirected_to settings_project_path(@project, tab: 'timelog_custom_fields')
    assert_empty TimelogCustomFieldsProject.where(project: @project)
  end

  test 'ignores custom fields that do not belong to time entries' do
    patch :update, params: {
      project_id: @project.id,
      project: { timelog_custom_field_ids: [IssueCustomField.find(1).id] }
    }

    assert_redirected_to settings_project_path(@project, tab: 'timelog_custom_fields')
    assert_empty TimelogCustomFieldsProject.where(project: @project)
  end

  test 'requires the project permission' do
    Role.find(1).remove_permission! :manage_timelog_custom_fields

    patch :update, params: {
      project_id: @project.id,
      project: { timelog_custom_field_ids: [@custom_field.id] }
    }

    assert_response :forbidden
    assert_empty TimelogCustomFieldsProject.where(project: @project)
  end
end
