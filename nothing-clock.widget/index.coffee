command: "date +'%H:%M|%a, %d %b'"

refreshFrequency: 1000

style: """
  top: 60px
  left: 60px
  font-family: 'Courier New', monospace
  color: #ffffff
  background: rgba(18, 18, 18, 0.88)
  border: 1px solid rgba(255, 255, 255, 0.18)
  border-radius: 22px
  padding: 20px 26px
  backdrop-filter: blur(12px)
  box-shadow: 0 10px 30px rgba(0,0,0,0.4)
  z-index: 10

  .time
    font-size: 48px
    font-weight: 700
    letter-spacing: 3px
    line-height: 1

  .bottom
    display: flex
    align-items: center
    justify-content: space-between
    margin-top: 10px
    font-size: 12px
    letter-spacing: 1.5px
    text-transform: uppercase
    color: rgba(255, 255, 255, 0.65)

  .dot
    width: 8px
    height: 8px
    border-radius: 50%
    background: #d71921
"""

render: (output) ->
  parts = output.trim().split("|")
  """
    <div class="time">#{parts[0]}</div>
    <div class="bottom">
      <span>#{parts[1]}</span>
      <span class="dot"></span>
    </div>
  """
