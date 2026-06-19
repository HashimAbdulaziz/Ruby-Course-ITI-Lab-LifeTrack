require_relative 'life_event'
require_relative 'event_router'
require_relative 'handlers/console_handler'
require_relative 'handlers/file_handler'
require_relative 'handlers/html_dashboard_handler'
require_relative 'handlers/slack_handler'

EVENT_TYPES = %w[Work Study Exercise Meal].freeze

def prompt_event
  puts "\n\e[1m\e[37m━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\e[0m"
  puts "\e[1mLog a new Life Event\e[0m"

  puts "\nSelect event type:"
  EVENT_TYPES.each_with_index { |t, i| puts "  #{i + 1}. #{t}" }
  print "Choice (1-#{EVENT_TYPES.size}): "
  type_index = gets.to_i - 1

  unless (0...EVENT_TYPES.size).cover?(type_index)
    puts "\e[31mInvalid choice.\e[0m"
    return nil
  end

  print "Description: "
  description = gets.chomp.strip
  if description.empty?
    puts "\e[31mDescription cannot be empty.\e[0m"
    return nil
  end

  print "Duration (minutes): "
  duration = gets.to_i
  if duration <= 0
    puts "\e[31mDuration must be a positive number.\e[0m"
    return nil
  end

  LifeEvent.new(EVENT_TYPES[type_index], description, duration, Time.now)
end

router = EventRouter.new
router.register(ConsoleHandler.new)
router.register(FileHandler.new)
router.register(HtmlDashboardHandler.new)
router.register(SlackHandler.new)

puts "\e[1m\e[32m== LifeTrack ==\e[0m"
puts "\e[90mObserver + Strategy | Outputs: Console, lifetrack.log, index.html, Slack\e[0m\n"

loop do
  puts "\n\e[1mOptions:\e[0m  [1] Log Event   [2] Quit"
  print "> "
  choice = gets.chomp.strip

  case choice
  when "1"
    event = prompt_event
    router.dispatch(event) if event
    puts "\n\e[32mEvent dispatched to all handlers.\e[0m"
    puts "\e[90m  index.html updated. Open it in your browser to see the dashboard.\e[0m"
  when "2"
    puts "\n\e[1m\e[32mGoodbye! Your life events have been saved.\e[0m\n"
    break
  else
    puts "\e[31mPlease enter 1 or 2.\e[0m"
  end
end
