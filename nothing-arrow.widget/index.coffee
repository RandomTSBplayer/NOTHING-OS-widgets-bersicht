command: "echo ready"
refreshFrequency: false

style: """
  top: 60px
  left: 340px
  width: 118px
  height: 118px
  background: rgba(18, 18, 18, 0.9)
  border: 1px solid rgba(255, 255, 255, 0.18)
  border-radius: 50%
  backdrop-filter: blur(12px)
  box-shadow: 0 10px 30px rgba(0,0,0,0.4)
  display: flex
  align-items: center
  justify-content: center
  cursor: pointer
  user-select: none
  transition: transform 0.18s ease, border-color 0.18s ease

  &:hover
    transform: scale(1.04)
    border-color: rgba(255, 255, 255, 0.45)

  .grid
    display: grid
    grid-template-columns: repeat(9, 6px)
    grid-gap: 4px

  .dot
    width: 6px
    height: 6px
    border-radius: 50%
    background: rgba(255, 255, 255, 0.12)
    transition: background 0.18s ease

  .dot.on
    background: #ffffff

  .dot.red
    background: #d71921
"""

render: ->
  arrow = [
    "000111111"
    "000011111"
    "000001111"
    "000011011"
    "000110011"
    "001100011"
    "011000000"
    "110000000"
    "100000000"
  ]

  dotsHtml = ""
  for row, r in arrow
    for ch, c in row
      cls = "dot"
      if ch == "1"
        cls += if (r == 0 and c == 8) then " red" else " on"
      dotsHtml += "<div class='#{cls}'></div>"

  "<div class='grid' id='arrow-btn'>#{dotsHtml}</div>"

afterRender: (domEl) ->
  domEl.querySelector('#arrow-btn').addEventListener 'click', =>
    @run "open -a Search"
