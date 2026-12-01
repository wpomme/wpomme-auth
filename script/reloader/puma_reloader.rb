# frozen_string_literal: true

class PumaReloader
  def initialize(reloader, command_list)
    reloader.add_observer(self)
    @command_list = command_list
  end

  def update(_last_file_mtimes, _new_last_file_mtimes)
    @command_list.each do |command|
      system(command)
    end
  end
end
