# frozen_string_literal: true

class TimelogCustomFieldsController < ApplicationController
  before_action :find_project
  before_action :authorize

  def update
    custom_field_ids = permitted_custom_field_ids

    TimelogCustomFieldsProject.transaction do
      TimelogCustomFieldsProject.where(project: @project).delete_all
      custom_field_ids.each do |custom_field_id|
        TimelogCustomFieldsProject.create!(project: @project, custom_field_id: custom_field_id)
      end
    end

    flash[:notice] = l(:notice_successful_update)
    redirect_to settings_project_path(@project, tab: 'timelog_custom_fields')
  rescue ActiveRecord::RecordInvalid => e
    flash[:error] = e.record.errors.full_messages.to_sentence
    redirect_to settings_project_path(@project, tab: 'timelog_custom_fields')
  end

  private

  def find_project
    @project = Project.find(params[:project_id])
  end

  def permitted_custom_field_ids
    project_params = params.fetch(:project, ActionController::Parameters.new)
                           .permit(timelog_custom_field_ids: [])
    requested_ids = Array(project_params[:timelog_custom_field_ids]).filter_map do |id|
      Integer(id, exception: false)
    end

    TimeEntryCustomField.where(id: requested_ids.uniq, is_for_all: false).pluck(:id)
  end
end
