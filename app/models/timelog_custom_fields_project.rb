# frozen_string_literal: true

class TimelogCustomFieldsProject < (defined?(ApplicationRecord) ? ApplicationRecord : ActiveRecord::Base)
  belongs_to :project
  belongs_to :custom_field

  validates :custom_field_id, uniqueness: { scope: :project_id }
  validate :custom_field_is_for_time_entries

  scope :for_project, ->(project) { where(project_id: project&.id) }

  def self.configured_custom_field_ids(project)
    return [] unless project

    for_project(project).pluck(:custom_field_id)
  end

  private

  def custom_field_is_for_time_entries
    return if custom_field.is_a?(TimeEntryCustomField) && !custom_field.is_for_all?

    errors.add(:custom_field, :invalid)
  end
end
