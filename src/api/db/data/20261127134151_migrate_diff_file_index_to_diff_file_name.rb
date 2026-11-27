# frozen_string_literal: true

class MigrateDiffFileIndexToDiffFileName < ActiveRecord::Migration[8.1]
  include ParsePackageDiff
  include BsRequestAction::Errors

  def up
    Comment.where.not(diff_file_index: nil).each do |comment|
      begin
        sd = comment.commentable.sourcediff(cacheonly: 0, tarlimit: 0, filelimit: 0, view: :xml)
        sourcediffs = sorted_filenames_from_sourcediff(sd)
      rescue DiffError, Project::UnknownObjectError, Package::UnknownObjectError => e
        next
      end

      next if sourcediffs.empty?

      filename = sourcediffs.first['filenames'][comment.diff_file_index]
      next if filename.blank?

      comment.diff_file_name = filename
    end
  end

  def down
    raise ActiveRecord::IrreversibleMigration
  end
end
