command: "top -l 1 -n 0 | grep 'CPU usage' | awk '{print int($3 + $5)}'"
refreshFrequency: 3000

style: """
  top: 40px
  right: 40px
  font-family: 'Courier New', monospace
  color: #ffffff
  user-select: none

  .board
    display: grid
    grid-template-columns: 155px 155px 72px 72px
    grid-template-rows: 72px 72px 145px 155px
    gap: 14px

  .tile
    background: #1b1b1c
    border-radius: 24px
    padding: 14px
    box-sizing: border-box
    position: relative
    overflow: hidden
    box-shadow: 0 8px 24px rgba(0,0,0,0.28)
    display: flex
    flex-direction: column
    justify-content: center
    align-items: center

  .circle
    border-radius: 50%

  .pill-v
    border-radius: 36px

  .pill-h
    border-radius: 36px

  .w-clock
    grid-column: 1 / 2
    grid-row: 1 / 3
  .w-clock .hm
    font-size: 36px
    font-weight: 700
    letter-spacing: 2px
  .w-clock .sec
    font-size: 20px
    opacity: 0.65

  .w-cpu
    grid-column: 2 / 3
    grid-row: 1 / 3
    justify-content: space-between
    align-items: stretch
  .cpu-top
    display: flex
    justify-content: space-between
    font-size: 13px
    font-weight: 700
  .cpu-sub
    display: flex
    justify-content: space-between
    font-size: 9px
    color: #999
    margin-top: 2px
  .cpu-bars
    display: flex
    align-items: flex-end
    gap: 3px
    height: 76px
    padding-top: 8px
  .bar
    flex: 1
    background-image: radial-gradient(#ffffff 1.4px, transparent 1.4px)
    background-size: 4px 4px
    min-height: 6px
    transition: height 0.4s ease

  .w-sun
    grid-column: 3 / 4
    grid-row: 1 / 2
    font-size: 9px
    text-align: center
    line-height: 1.3
    color: #ccc

  .w-coffee
    grid-column: 3 / 4
    grid-row: 2 / 3
    cursor: pointer
    font-size: 22px
  .w-coffee.active
    border: 1px solid #d71921

  .w-pomo
    grid-column: 4 / 5
    grid-row: 1 / 3
    cursor: pointer
    font-size: 15px
    font-weight: 700
    letter-spacing: 3px
    line-height: 1.35
    text-align: center

  .w-world
    grid-column: 1 / 4
    grid-row: 3 / 4
    justify-content: space-between
    align-items: stretch
    padding: 16px 22px
  .cities
    display: flex
    justify-content: space-between
    text-align: center
  .city-time
    font-size: 16px
    font-weight: 700
  .city-code
    font-size: 12px
    margin-top: 2px
  .city-diff
    font-size: 9px
    color: #888
  .slider-wrap
    display: flex
    align-items: center
    gap: 10px
    font-size: 9px
    color: #888
  input[type=range]
    flex: 1
    accent-color: #ffffff
    cursor: pointer

  .w-deck
    grid-column: 4 / 5
    grid-row: 3 / 4
    padding: 10px
    justify-content: space-between
  .screen-box
    width: 100%
    height: 44px
    background: #2b2b2e
    border-radius: 12px
  .deck-bottom
    width: 100%
    display: flex
    justify-content: space-between
    align-items: center
    padding-top: 8px
  .speaker-dots
    width: 24px
    height: 24px
    background-image: radial-gradient(rgba(255,255,255,0.25) 1.2px, transparent 1.2px)
    background-size: 5px 5px
    position: relative
  .speaker-dots::after
    content: ''
    position: absolute
    top: 0
    left: 0
    width: 4px
    height: 4px
    border-radius: 50%
    background: #fff
  .red-btn
    width: 26px
    height: 26px
    border-radius: 50%
    background: #d71921
    cursor: pointer

  .w-clip
    grid-column: 1 / 2
    grid-row: 4 / 5
    cursor: pointer
    justify-content: space-between
    padding: 24px 14px
  .lock-icon
    font-size: 32px
  .clip-label
    font-size: 11px
    color: #ccc

  .w-spin
    grid-column: 2 / 3
    grid-row: 4 / 5
    cursor: pointer
  .spinner
    width: 105px
    height: 105px
    transition: transform 1.6s cubic-bezier(0.15, 0.85, 0.35, 1)

  .w-counter
    grid-column: 3 / 5
    grid-row: 4 / 5
    align-self: start
    height: 54px
    font-size: 12px
    font-weight: 700
    letter-spacing: 1px
"""

render: (output) ->
  cpu = parseInt(output) or 24
  """
    <div class="board">
      <div class="tile circle w-clock">
        <div><span class="hm" id="clk-hm">00:00</span><span class="sec" id="clk-sec">00</span></div>
      </div>

      <div class="tile w-cpu">
        <div>
          <div class="cpu-top"><span>CPU</span><span id="cpu-val">#{cpu}%</span></div>
          <div class="cpu-sub"><span>APPLE SILICON</span><span>ACTIVE</span></div>
        </div>
        <div class="cpu-bars" id="cpu-bars"></div>
      </div>

      <div class="tile circle w-sun">Sunrise at<br><b>6:27 AM</b></div>

      <div class="tile circle w-coffee" id="coffee-btn" title="Keep Awake">☕</div>

      <div class="tile pill-v w-pomo" id="pomo-btn">PO<br>MO<br>DO<br>RO</div>

      <div class="tile w-world">
        <div class="cities">
          <div><div class="city-time" id="t-blr">--:--</div><div class="city-code">BLR</div><div class="city-diff">Same Time</div></div>
          <div><div class="city-time" id="t-nyc">--:--</div><div class="city-code">NYC</div><div class="city-diff">-10.5 hrs</div></div>
          <div><div class="city-time" id="t-dxb">--:--</div><div class="city-code">DXB</div><div class="city-diff">-1.5 hrs</div></div>
        </div>
        <div class="slider-wrap">
          <span id="offset-lbl">0:00 hrs</span>
          <input type="range" id="time-slider" min="-12" max="12" step="0.5" value="0">
          <span id="slider-end">NOW</span>
        </div>
      </div>

      <div class="tile w-deck">
        <div class="screen-box"></div>
        <div class="deck-bottom">
          <div class="speaker-dots"></div>
          <div class="red-btn" id="red-btn" title="Mute / Unmute"></div>
        </div>
      </div>

      <div class="tile w-clip" id="clip-btn">
        <div class="lock-icon" id="lock-ico">🔒</div>
        <div class="clip-label" id="clip-lbl">Clipboard</div>
      </div>

      <div class="tile circle w-spin" id="spin-box">
        <svg class="spinner" id="spinner-svg" viewBox="0 0 100 100">
          <path d="M50 18 C62 18 65 34 58 42 C68 42 82 48 78 60 C74 72 60 66 54 58 C48 66 34 72 30 60 C26 48 40 42 50 42 C43 34 38 18 50 18 Z" fill="#6e6e73"/>
          <circle cx="50" cy="24" r="9" fill="#1b1b1c"/><circle cx="50" cy="24" r="4" fill="#8e8e93"/>
          <circle cx="71" cy="58" r="9" fill="#1b1b1c"/><circle cx="71" cy="58" r="4" fill="#8e8e93"/>
          <circle cx="29" cy="58" r="9" fill="#1b1b1c"/><circle cx="29" cy="58" r="4" fill="#8e8e93"/>
          <circle cx="50" cy="48" r="8" fill="#8e8e93"/>
        </svg>
      </div>

      <div class="tile pill-h w-counter" id="live-ms">27.294194951</div>
    </div>
  """

update: (output, domEl) ->
  cpu = parseInt(output) or 20
  domEl.querySelector('#cpu-val').textContent = "#{cpu}%"
  bars = domEl.querySelector('#cpu-bars')
  if bars
    b = document.createElement('div')
    b.className = 'bar'
    b.style.height = "#{Math.max(10, Math.min(100, cpu))}%"
    bars.appendChild(b)
    bars.removeChild(bars.firstChild) if bars.children.length > 18

afterRender: (domEl) ->
  bars = domEl.querySelector('#cpu-bars')
  for h in [65,30,15,45,75,35,20,10,8,8,8,10,15,35,70,55,40,25]
    b = document.createElement('div')
    b.className = 'bar'
    b.style.height = "#{h}%"
    bars.appendChild(b)

  offsetHrs = 0
  slider = domEl.querySelector('#time-slider')
  fmt = (date, tz) ->
    date.toLocaleTimeString('en-GB', { timeZone: tz, hour: '2-digit', minute: '2-digit' })

  tick = ->
    now = new Date(Date.now() + offsetHrs * 3600000)
    realNow = new Date()
    domEl.querySelector('#clk-hm').textContent = realNow.toLocaleTimeString('en-GB', { hour: '2-digit', minute: '2-digit' })
    domEl.querySelector('#clk-sec').textContent = String(realNow.getSeconds()).padStart(2, '0')
    domEl.querySelector('#t-blr').textContent = fmt(now, 'Asia/Kolkata')
    domEl.querySelector('#t-nyc').textContent = fmt(now, 'America/New_York')
    domEl.querySelector('#t-dxb').textContent = fmt(now, 'Asia/Dubai')
    domEl.querySelector('#live-ms').textContent = (Date.now() / 100000).toFixed(8)

  slider.addEventListener 'input', (e) ->
    offsetHrs = parseFloat(e.target.value)
    domEl.querySelector('#offset-lbl').textContent = "#{offsetHrs}:00 hrs"
    tick()

  setInterval(tick, 200)
  tick()

  pomoRunning = false
  pomoSec = 1500
  pomoEl = domEl.querySelector('#pomo-btn')
  setInterval ->
    if pomoRunning and pomoSec > 0
      pomoSec--
      m = String(Math.floor(pomoSec / 60)).padStart(2, '0')
      s = String(pomoSec % 60).padStart(2, '0')
      pomoEl.innerHTML = "#{m}<br>:<br>#{s}"
  , 1000

  pomoEl.addEventListener 'click', ->
    pomoRunning = !pomoRunning
    if !pomoRunning
      pomoSec = 1500
      pomoEl.innerHTML = "PO<br>MO<br>DO<br>RO"

  angle = 0
  domEl.querySelector('#spin-box').addEventListener 'click', ->
    angle += 1080 + Math.floor(Math.random() * 360)
    domEl.querySelector('#spinner-svg').style.transform = "rotate(#{angle}deg)"

  domEl.querySelector('#clip-btn').addEventListener 'click', =>
    @run "pbcopy < /dev/null"
    domEl.querySelector('#clip-lbl').textContent = "Cleared!"
    setTimeout (-> domEl.querySelector('#clip-lbl').textContent = "Clipboard"), 1500

  awake = false
  domEl.querySelector('#coffee-btn').addEventListener 'click', =>
    awake = !awake
    domEl.querySelector('#coffee-btn').classList.toggle('active', awake)
    @run(if awake then "caffeinate -d -t 3600 &" else "killall caffeinate")

  domEl.querySelector('#red-btn').addEventListener 'click', =>
    @run "osascript -e 'set volume output muted not (output muted of (get volume settings))'"
