# Detects any connected Bluetooth audio device and reads battery percentage(s) via macOS system_profiler
command: """
system_profiler -json SPBluetoothDataType 2>/dev/null | python3 -c '
import sys, json

try:
    data = json.load(sys.stdin)
    bt = data.get("SPBluetoothDataType", [{}])[0]
    connected = bt.get("device_connected", [])
    
    audio_device = None
    for item in connected:
        for name, info in item.items():
            minor = info.get("device_minorType", "").lower()
            if any(k in minor for k in ["headphone", "headset", "speaker", "audio"]):
                audio_device = (name, info)
                break
        if audio_device:
            break
            
    if not audio_device and connected:
        name, info = next(iter(connected[0].items()))
        audio_device = (name, info)

    if audio_device:
        name, info = audio_device
        main_batt = info.get("device_batteryLevelMain") or info.get("device_batteryLevel")
        left_batt = info.get("device_batteryLevelLeft") or main_batt or "100%"
        right_batt = info.get("device_batteryLevelRight") or main_batt or "100%"
        print(json.dumps({"connected": True, "left": left_batt, "right": right_batt}))
    else:
        print(json.dumps({"connected": False, "left": "--%", "right": "--%"}))
except Exception:
    print(json.dumps({"connected": False, "left": "--%", "right": "--%"}))
'
"""

refreshFrequency: 5000

render: (output) ->
  data = { connected: false, left: "--%", right: "--%" }
  try
    data = JSON.parse(output)
  catch e
    data = { connected: false, left: "--%", right: "--%" }

  stateClass = if data.connected then "connected" else "disconnected"

  """
  <div class="nothing-widget #{stateClass}">
    <div class="buds-container">
      <!-- Left Earbud (White Dot) -->
      <svg viewBox="0 0 80 110" class="bud left-bud">
        <path d="M 46 14 C 24 14, 10 28, 10 46 C 10 62, 22 72, 34 72 L 34 94 C 34 101, 40 106, 47 106 C 54 106, 60 101, 60 94 L 60 66 C 68 60, 72 50, 72 40 C 72 24, 60 14, 46 14 Z" fill="#EAEAEA"/>
        <ellipse cx="14" cy="48" rx="9" ry="15" transform="rotate(-18 14 48)" fill="#D4D4D4"/>
        <ellipse cx="11" cy="49" rx="6" ry="11" transform="rotate(-18 11 49)" fill="#F5F5F5"/>
        <rect x="37" y="26" width="20" height="76" rx="10" fill="#18191B" stroke="#7A7A7A" stroke-width="2"/>
        <circle cx="47" cy="38" r="8" fill="#2A2B2E" stroke="#9E9E9E" stroke-width="1.5"/>
        <circle cx="47" cy="38" r="3.5" fill="#FFFFFF" class="accent-dot"/>
        <line x1="47" y1="53" x2="47" y2="85" stroke="#5C5E62" stroke-width="2.5" stroke-dasharray="2 3" stroke-linecap="round"/>
        <rect x="43" y="91" width="8" height="3" rx="1.5" fill="#9E9E9E"/>
      </svg>

      <!-- Right Earbud (Red Dot) -->
      <svg viewBox="0 0 80 110" class="bud right-bud">
        <path d="M 34 14 C 56 14, 70 28, 70 46 C 70 62, 58 72, 46 72 L 46 94 C 46 101, 40 106, 33 106 C 26 106, 20 101, 20 94 L 20 66 C 12 60, 8 50, 8 40 C 8 24, 20 14, 34 14 Z" fill="#EAEAEA"/>
        <ellipse cx="66" cy="48" rx="9" ry="15" transform="rotate(18 66 48)" fill="#D4D4D4"/>
        <ellipse cx="69" cy="49" rx="6" ry="11" transform="rotate(18 69 49)" fill="#F5F5F5"/>
        <rect x="23" y="26" width="20" height="76" rx="10" fill="#18191B" stroke="#7A7A7A" stroke-width="2"/>
        <circle cx="33" cy="38" r="8" fill="#2A2B2E" stroke="#9E9E9E" stroke-width="1.5"/>
        <circle cx="33" cy="38" r="3.5" fill="#D71921" class="accent-dot red-dot"/>
        <line x1="33" y1="53" x2="33" y2="85" stroke="#5C5E62" stroke-width="2.5" stroke-dasharray="2 3" stroke-linecap="round"/>
        <rect x="29" y="91" width="8" height="3" rx="1.5" fill="#9E9E9E"/>
      </svg>
    </div>

    <div class="battery-row">
      <span class="pct">#{data.left}</span>
      <span class="pct">#{data.right}</span>
    </div>
  </div>
  """

style: """
  /* Aligned flush with the left edge of Clock & Dino Run */
  top: 342px
  left: 44px

  font-family: "NDot 57", "NType 82", "DotGothic16", "Courier New", monospace
  user-select: none

  .nothing-widget
    width: 164px
    height: 164px
    box-sizing: border-box
    padding: 18px 14px 16px 14px
    border-radius: 24px
    background: rgba(22, 23, 25, 0.92)
    backdrop-filter: blur(12px)
    -webkit-backdrop-filter: blur(12px)
    border: 1px solid rgba(255, 255, 255, 0.14)
    box-shadow: 0 10px 26px rgba(0, 0, 0, 0.45)
    display: flex
    flex-direction: column
    align-items: center
    justify-content: space-between
    transition: opacity 0.3s ease, border-color 0.3s ease

  .disconnected
    opacity: 0.72

  .disconnected .bud
    filter: grayscale(100%) opacity(0.65)

  .connected
    opacity: 1
    border-color: rgba(255, 255, 255, 0.22)

  .buds-container
    display: flex
    align-items: center
    justify-content: center
    gap: 6px
    margin-top: 2px

  .bud
    width: 60px
    height: 84px
    transition: filter 0.3s ease

  .battery-row
    width: 100%
    display: flex
    justify-content: space-around
    align-items: center
    padding: 0 4px

  .pct
    color: #E6E6E6
    font-size: 16px
    letter-spacing: 1px
    font-weight: 500
"""
