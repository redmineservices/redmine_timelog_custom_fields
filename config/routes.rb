# frozen_string_literal: true

Rails.application.routes.draw do
  patch 'projects/:project_id/timelog-custom-fields',
        to: 'timelog_custom_fields#update',
        as: 'project_timelog_custom_fields'
end
