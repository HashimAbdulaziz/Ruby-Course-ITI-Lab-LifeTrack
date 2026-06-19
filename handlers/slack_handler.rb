require_relative '../handler'

class SlackHandler < Handler
  def handle(event)
    puts "\e[36m[SLACK API] Sending notification... " \
         "\"#{event.type}: #{event.description} (#{event.duration_minutes}min)\"\e[0m"
  end
end
