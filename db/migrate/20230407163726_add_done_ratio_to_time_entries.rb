# frozen_string_literal: true

# Kept as a no-op so installations that ran the historical 1.x migration retain
# a consistent migration history. These columns are unrelated to this plugin and
# version 2.0 intentionally neither creates nor removes them.
class AddDoneRatioToTimeEntries < ActiveRecord::Migration[6.1]
  def up; end

  def down; end
end
