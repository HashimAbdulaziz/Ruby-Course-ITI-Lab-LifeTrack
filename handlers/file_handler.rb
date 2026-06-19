require_relative '../handler'

LOG_FILE = "lifetrack.log"

class FileHandler < Handler
  def handle(event)
    File.open(LOG_FILE, "a") do |f|
      f.puts "[#{event.timestamp.strftime('%Y-%m-%d %H:%M:%S')}] " \
             "TYPE=#{event.type} | " \
             "DURATION=#{event.duration_minutes}min | " \
             "DESC=#{event.description}"
    end
  end
end
