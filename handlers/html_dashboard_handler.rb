require_relative '../handler'

HTML_FILE = "index.html"

TYPE_COLORS = {
  "Work"     => "#4f8ef7",
  "Study"    => "#a855f7",
  "Exercise" => "#22c55e",
  "Meal"     => "#f59e0b"
}.freeze



class HtmlDashboardHandler < Handler
  def initialize
    @events = []
  end

  def handle(event)
    @events << event
    File.write(HTML_FILE, build_html)
  end

  private

  def build_html
    total_minutes = @events.sum(&:duration_minutes)
    hours, mins   = total_minutes.divmod(60)

    <<~HTML
      <!DOCTYPE html>
      <html lang="en">
      <head>
        <meta charset="UTF-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
        <title>LifeTrack Dashboard</title>
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap" rel="stylesheet" />
        <style>
          *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
          body {
            font-family: 'Inter', sans-serif;
            background: #0f1117;
            color: #e2e8f0;
            min-height: 100vh;
            padding: 2rem;
          }
          header {
            text-align: center;
            margin-bottom: 2.5rem;
          }
          header h1 {
            font-size: 2.5rem;
            font-weight: 700;
            background: linear-gradient(135deg, #4f8ef7, #a855f7);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
          }
          header p { color: #64748b; margin-top: 0.4rem; font-size: 0.95rem; }
          .stats {
            display: flex;
            gap: 1.5rem;
            justify-content: center;
            flex-wrap: wrap;
            margin-bottom: 2.5rem;
          }
          .stat-card {
            background: #1e2130;
            border: 1px solid #2d3148;
            border-radius: 16px;
            padding: 1.2rem 2rem;
            text-align: center;
            min-width: 140px;
          }
          .stat-card .value {
            font-size: 2rem;
            font-weight: 700;
            background: linear-gradient(135deg, #4f8ef7, #a855f7);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
          }
          .stat-card .label { font-size: 0.8rem; color: #64748b; margin-top: 0.25rem; text-transform: uppercase; letter-spacing: 0.05em; }
          .events-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
            gap: 1.2rem;
          }
          .event-card {
            background: #1e2130;
            border-radius: 16px;
            padding: 1.4rem;
            border-left: 4px solid var(--accent);
            transition: transform 0.2s ease, box-shadow 0.2s ease;
            animation: fadeIn 0.4s ease;
          }
          .event-card:hover { transform: translateY(-3px); box-shadow: 0 8px 30px rgba(0,0,0,0.4); }
          @keyframes fadeIn { from { opacity: 0; transform: translateY(10px); } to { opacity: 1; transform: translateY(0); } }
          .event-header {
            display: flex;
            align-items: center;
            gap: 0.6rem;
            margin-bottom: 0.75rem;
          }
          .event-icon { font-size: 1.4rem; }
          .event-type {
            font-weight: 700;
            font-size: 1rem;
            color: var(--accent);
          }
          .event-time { margin-left: auto; font-size: 0.75rem; color: #64748b; }
          .event-desc { font-size: 0.9rem; color: #cbd5e1; margin-bottom: 0.75rem; line-height: 1.5; }
          .event-duration {
            display: inline-block;
            background: rgba(255,255,255,0.05);
            border-radius: 999px;
            padding: 0.2rem 0.75rem;
            font-size: 0.78rem;
            color: #94a3b8;
          }
          footer { text-align: center; margin-top: 3rem; color: #334155; font-size: 0.8rem; }
        </style>
      </head>
      <body>
        <header>
          <h1>LifeTrack</h1>
          <p>Your life events, beautifully logged.</p>
        </header>
        <section class="stats">
          <div class="stat-card">
            <div class="value">#{@events.size}</div>
            <div class="label">Events</div>
          </div>
          <div class="stat-card">
            <div class="value">#{hours}h #{mins}m</div>
            <div class="label">Total Time</div>
          </div>
          #{type_breakdown_cards}
        </section>
        <div class="events-grid">
          #{event_cards}
        </div>
        <footer>Last updated: #{Time.now.strftime('%Y-%m-%d %H:%M:%S')} &bull; LifeTrack</footer>
      </body>
      </html>
    HTML
  end

  def type_breakdown_cards
    @events.group_by(&:type).map do |type, evs|
      color = TYPE_COLORS.fetch(type, "#94a3b8")
      mins  = evs.sum(&:duration_minutes)
      <<~CARD
        <div class="stat-card" style="border-top: 3px solid #{color};">
          <div class="value" style="background: #{color}; -webkit-background-clip: text; -webkit-text-fill-color: transparent; background-clip: text;">#{evs.size}</div>
          <div class="label">#{type} &bull; #{mins}m</div>
        </div>
      CARD
    end.join
  end

  def event_cards
    @events.reverse.map do |e|
      color = TYPE_COLORS.fetch(e.type, "#94a3b8")
      <<~CARD
        <div class="event-card" style="--accent: #{color};">
          <div class="event-header">
            <span class="event-type">#{e.type}</span>
            <span class="event-time">#{e.timestamp.strftime('%H:%M')}</span>
          </div>
          <p class="event-desc">#{e.description}</p>
          <span class="event-duration">#{e.duration_minutes} min</span>
        </div>
      CARD
    end.join
  end
end
