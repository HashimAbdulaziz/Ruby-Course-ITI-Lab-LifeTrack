require_relative '../handler'

class ConsoleHandler < Handler

  COLORS = { "Work" => "\e[34m", "Study" => "\e[35m", "Exercise" => "\e[32m", "Meal" => "\e[33m" }.freeze
  RESET = "\e[0m"
  BOLD  = "\e[1m"

  def handle(event)
    color = COLORS.fetch(event.type, "\e[37m")
    puts "\n#{color}[#{event.timestamp.strftime('%Y-%m-%d %H:%M')}] #{event.type.upcase} -- #{event.description} (#{event.duration_minutes} min)#{RESET}"
    puts "#{color}#{BOLD}Event logged.#{RESET}"
  end
end
