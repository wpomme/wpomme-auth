# frozen_string_literal: true

class ReloadPrinter
  def initialize(reloader)
    reloader.add_observer(self)
  end

  def update(last_file_mtimes, new_last_file_mtimes)
    diff = new_last_file_mtimes.reject do |k, v|
      last_file_mtimes[k] == v
    end
    puts 'Detect a file modification. Restart web server.'
    puts "File Modification: #{diff}"
  end
end
