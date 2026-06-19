# LifeTrack

A CLI app for logging life events built for the ITI Ruby Course — Phase 3 lab. The goal of the phase was to design a system using the Observer and Strategy patterns while following SOLID principles, then implement it in Ruby without relying on any external gems.

---

## What it does

You run the program, pick an event type, enter a short description and how long it took, and the app fans that event out to four independent outputs simultaneously. Each output does one thing and one thing only. None of them know the others exist.

The four outputs are:

- Terminal — prints a color-coded log line directly to the console
- File — appends the event to `lifetrack.log` in plain text
- HTML dashboard — rewrites `index.html` from scratch on every single event, giving you a dark-mode page you can open in any browser
- Slack simulation — prints what a real Slack webhook call would send

---

## How to run

No setup needed. No gems required.

```bash
cd Day1/LifeTrack
ruby main.rb
```

When you log an event, `lifetrack.log` and `index.html` are written to the same directory. Open `index.html` in your browser to see the dashboard.

---

## File structure

```
LifeTrack/
  main.rb                         entry point, wires everything together
  life_event.rb                   the data struct (type, description, duration, timestamp)
  handler.rb                      abstract base class with NotImplementedError guard
  event_router.rb                 registers handlers, dispatches events to all of them
  handlers/
    console_handler.rb            prints the event to the terminal
    file_handler.rb               appends to lifetrack.log
    html_dashboard_handler.rb     rewrites index.html on every event
    slack_handler.rb              simulates a Slack webhook notification
  ANSWERS.md                      SOLID self-check and Architect's Test written answers
```

---

## The design

The system is built around two patterns.

**Observer** is the router. When an event is dispatched, every registered handler gets notified. The router holds a list of handlers and calls `handle(event)` on each one. It has no idea what any of them do.

**Strategy** is each handler. They all share the same interface — one method, `handle(event)` — and they are completely interchangeable from the router's perspective. Swapping one out or adding a new one does not require touching the router.

---

## How SOLID shows up in the code

**Single Responsibility** — every class has one job. The router dispatches. The file handler writes to disk. The menu loop is in main.rb and nowhere else.

**Open/Closed** — adding the Slack handler meant creating one new file and adding two lines in main.rb. Nothing else was opened or edited.

**Liskov Substitution** — any handler in the registered list can be replaced with another Handler subclass and the system keeps working the same way.

**Interface Segregation** — the base Handler class defines exactly one method. No subclass is forced to implement anything it does not need.

**Dependency Inversion** — open `event_router.rb`. The names ConsoleHandler, FileHandler, HtmlDashboardHandler, and SlackHandler do not appear anywhere in that file. The router depends only on the abstraction.

---

## Adding a new output

Create a new file in `handlers/`, inherit from `Handler`, implement `handle(event)`. Then go to `main.rb` and add two lines: one require and one register call. That is the entire change.

---

ITI Ruby Course — Day 1, Phase 3
