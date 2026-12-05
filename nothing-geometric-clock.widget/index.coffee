# Refresh every second so the clock stays accurate
refreshFrequency: 1000

# Shell command to get current 12-hour time (change %I to %H for 24-hour)
command: "date +'%I:%M'"

# Positioning and styling on your Mac desktop
style: """
  top: 12%
  left: 50%
  transform: translateX(-50%)
  user-select: none
  pointer-events: none
  filter: drop-shadow(0 8px 24px rgba(0, 0, 0, 0.35))

  .clock-container
    display: flex
    align-items: center
    gap: 14px

  .digit
    height: 140px
    width: auto
    overflow: visible

  .colon
    display: flex
    flex-direction: column
    justify-content: center
    gap: 28px
    padding: 0 4px

  .colon-dot
    width: 16px
    height: 16px
    border-radius: 50%
    background-color: #ffffff
"""

# Initial placeholder HTML
render: -> """
  <div class="clock-container"></div>
"""

# Update the DOM whenever the command runs
update: (output, domEl) ->
  RED = "#E61919"
  WHITE = "#FFFFFF"

  getDigitSVG = (char) ->
    switch char
      when "0"
        """
        <svg class="digit" viewBox="0 0 95 140">
          <rect x="5" y="10" width="85" height="120" rx="42.5" fill="#{RED}" />
          <circle cx="47.5" cy="70" r="24" fill="#{WHITE}" />
        </svg>
        """
      when "1"
        """
        <svg class="digit" viewBox="0 0 75 140">
          <rect x="30" y="10" width="36" height="120" rx="6" fill="#{RED}" />
          <circle cx="24" cy="34" r="21" fill="#{WHITE}" />
        </svg>
        """
      when "2"
        """
        <svg class="digit" viewBox="0 0 95 140">
          <path d="M 10 52 C 10 22, 32 10, 52 10 C 76 10, 90 26, 90 48 C 90 68, 76 82, 54 96 L 90 96 L 90 130 L 10 130 L 10 104 C 10 86, 48 66, 52 50 C 54 42, 46 38, 38 42 Z" fill="#{RED}" />
          <circle cx="34" cy="40" r="21" fill="#{WHITE}" />
        </svg>
        """
      when "3"
        """
        <svg class="digit" viewBox="0 0 95 140">
          <path d="M 48 10 C 76 10, 90 25, 90 44 C 90 58, 80 66, 68 70 C 82 74, 92 84, 92 100 C 92 120, 74 130, 48 130 L 42 130 L 42 10 L 48 10 Z" fill="#{RED}" />
          <circle cx="32" cy="38" r="22" fill="#{WHITE}" />
          <circle cx="32" cy="102" r="22" fill="#{WHITE}" />
        </svg>
        """
      when "4"
        """
        <svg class="digit" viewBox="0 0 95 140">
          <path d="M 52 10 L 84 10 L 84 82 L 94 82 L 94 110 L 84 110 L 84 130 L 50 130 L 50 110 L 8 110 L 8 82 L 52 10 Z" fill="#{RED}" />
          <circle cx="32" cy="56" r="20" fill="#{WHITE}" />
        </svg>
        """
      when "5"
        """
        <svg class="digit" viewBox="0 0 95 140">
          <path d="M 16 10 L 86 10 L 86 38 L 46 38 L 46 54 C 74 52, 92 68, 92 92 C 92 118, 72 130, 46 130 C 24 130, 10 118, 8 100 L 42 100 Z" fill="#{RED}" />
          <circle cx="64" cy="88" r="21" fill="#{WHITE}" />
        </svg>
        """
      when "6"
        """
        <svg class="digit" viewBox="0 0 95 140">
          <path d="M 68 10 C 32 10, 8 42, 8 82 C 8 114, 28 130, 52 130 C 78 130, 92 112, 92 88 C 92 66, 76 52, 54 52 C 44 52, 38 56, 34 62 C 36 44, 50 36, 68 36 Z" fill="#{RED}" />
          <circle cx="64" cy="90" r="21" fill="#{WHITE}" />
        </svg>
        """
      when "7"
        """
        <svg class="digit" viewBox="0 0 95 140">
          <path d="M 10 10 L 90 10 L 90 36 L 54 130 L 18 130 L 52 40 L 10 40 Z" fill="#{RED}" />
          <circle cx="24" cy="60" r="20" fill="#{WHITE}" />
        </svg>
        """
      when "8"
        """
        <svg class="digit" viewBox="0 0 95 140">
          <rect x="8" y="10" width="79" height="120" rx="39.5" fill="#{RED}" />
          <circle cx="47.5" cy="44" r="18" fill="#{WHITE}" />
          <circle cx="47.5" cy="96" r="19" fill="#{WHITE}" />
        </svg>
        """
      when "9"
        """
        <svg class="digit" viewBox="0 0 95 140">
          <path d="M 27 130 C 63 130, 87 98, 87 58 C 87 26, 67 10, 43 10 C 17 10, 3 28, 3 52 C 3 74, 19 88, 41 88 C 51 88, 57 84, 61 78 C 59 96, 45 104, 27 104 Z" fill="#{RED}" />
          <circle cx="31" cy="50" r="21" fill="#{WHITE}" />
        </svg>
        """
      else
        ""

  timeStr = (output or "12:35").trim()
  [hours, minutes] = timeStr.split(":")
  hours ?= "12"
  minutes ?= "35"

  hoursHTML = (getDigitSVG(d) for d in hours.split("")).join("")
  minutesHTML = (getDigitSVG(d) for d in minutes.split("")).join("")

  colonHTML = """
    <div class="colon">
      <div class="colon-dot"></div>
      <div class="colon-dot"></div>
    </div>
  """

  $(domEl).find(".clock-container").html(hoursHTML + colonHTML + minutesHTML)
