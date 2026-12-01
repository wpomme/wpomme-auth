# frozen_string_literal: true

require 'observer'

# reloader = FileChangeDetector.new(['lib/', 'web/', 'test/'])
class FileChangeDetector
  include Observable

  def initialize(dirs)
    @dirs = dirs
  end

  def run
    last_file_mtimes = file_mtimes(base_files)

    loop do
      sleep 3

      new_last_file_mtimes = file_mtimes(base_files)

      next if last_file_mtimes == new_last_file_mtimes

      changed
      notify_observers(last_file_mtimes, new_last_file_mtimes)

      last_file_mtimes = new_last_file_mtimes
    end
  end

  private

  def base_files
    @dirs.map do |dir|
      base_dir = File.join('./', dir)
      Dir.glob('**/*.rb', base: base_dir).map do |rel|
        File.join(base_dir, rel)
      end
    end.flatten
  end

  def file_mtimes(files)
    files.to_h do |file|
      [file, File.mtime(file)]
    end
  end
end
