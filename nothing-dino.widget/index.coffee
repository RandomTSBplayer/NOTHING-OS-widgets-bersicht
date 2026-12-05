command: "echo ready"
refreshFrequency: false

style: """
  top: 210px
  left: 60px
  font-family: 'Courier New', monospace
  color: #ffffff
  background: rgba(18, 18, 18, 0.9)
  border: 1px solid rgba(255, 255, 255, 0.18)
  border-radius: 22px
  padding: 16px 20px
  backdrop-filter: blur(12px)
  box-shadow: 0 10px 30px rgba(0,0,0,0.4)
  user-select: none
  cursor: pointer

  .header
    display: flex
    justify-content: space-between
    align-items: center
    font-size: 11px
    letter-spacing: 1.5px
    color: rgba(255, 255, 255, 0.6)
    margin-bottom: 8px

  .dot
    display: inline-block
    width: 7px
    height: 7px
    border-radius: 50%
    background: #d71921
    margin-right: 6px

  canvas
    display: block
    border-bottom: 1px dashed rgba(255, 255, 255, 0.3)
"""

render: ->
  """
    <div id="dino-box">
      <div class="header">
        <span><span class="dot"></span>DINO RUN</span>
        <span id="dino-score">0000</span>
      </div>
      <canvas id="dino-canvas" width="230" height="75"></canvas>
    </div>
  """

afterRender: (domEl) ->
  canvas = domEl.querySelector('#dino-canvas')
  ctx = canvas.getContext('2d')
  scoreEl = domEl.querySelector('#dino-score')

  dinoY = 46
  velY = 0
  jumping = false
  cactusX = 240
  score = 0
  gameOver = false

  dinoRows = [
    "00111"
    "00101"
    "00111"
    "10110"
    "11111"
    "01110"
    "01010"
  ]

  cactusRows = [
    "010"
    "110"
    "111"
    "011"
    "010"
  ]

  jump = ->
    if gameOver
      gameOver = false
      cactusX = 240
      score = 0
      scoreEl.textContent = '0000'
      dinoY = 46
      velY = 0
    else if !jumping
      velY = -7.8
      jumping = true

  domEl.querySelector('#dino-box').addEventListener 'click', jump

  drawDots = (rows, offsetX, offsetY, color) ->
    ctx.fillStyle = color
    for row, r in rows
      for ch, c in row
        if ch == '1'
          ctx.beginPath()
          ctx.arc(offsetX + c * 4, offsetY + r * 4, 1.5, 0, Math.PI * 2)
          ctx.fill()

  loopGame = ->
    ctx.clearRect(0, 0, 230, 75)

    if !gameOver
      if jumping
        dinoY += velY
        velY += 0.55
        if dinoY >= 46
          dinoY = 46
          jumping = false

      cactusX -= 3.2
      if cactusX < -15
        cactusX = 235 + Math.random() * 60
        score += 10
        scoreEl.textContent = String(score).padStart(4, '0')

      if cactusX < 34 and cactusX > 12 and dinoY > 34
        gameOver = true

    drawDots(dinoRows, 18, dinoY, if gameOver then '#d71921' else '#ffffff')
    drawDots(cactusRows, cactusX, 54, '#d71921')

    if gameOver
      ctx.fillStyle = 'rgba(255,255,255,0.85)'
      ctx.font = 'bold 11px Courier New'
      ctx.fillText('GAME OVER - CLICK TO RETRY', 35, 32)

    requestAnimationFrame(loopGame)

  loopGame()
