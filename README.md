# Hex-TeaReading
Install the folder in resources and add `ensure Hex-TeaReading` to server.cfg. OneSync is required for server-side proximity validation when sharing. No framework or inventory required.

/tearead opens or closes the interface. Choose one omen or a three-symbol spread. Share using a nearby player's server ID; recipient uses /teaaccept within 30 seconds. Escape or Backspace closes the UI (Backspace edits text while typing a player ID). Config.lua controls command, cooldown, distance, size, and relative weights. outcomes.lua contains all 80 symbols and interpretations. Images are locally generated stippled pictograms, not hand-painted art. Three-symbol draws are without replacement. Readings are fictional RP prompts, not predictions or gameplay effects. No tea item is consumed and no in-world ped animation is included. Readings are held in memory until disconnect or restart.

Testing: asset count and JavaScript syntax checked; live FiveM testing required. Test both reading modes, cooldown, sharing within and outside range, acceptance, and focus restoration.

## Interactive reveal
Click each cup to swirl and reveal its fortune. Sharing becomes available after all cups are revealed. Config.SwirlDuration controls the animation duration in milliseconds. Shared readings also use the reveal interaction.

Duplicate prevention: each connected player draws every enabled unique symbol before their pool resets. A spread never repeats a symbol, including across a pool reset. History is session-only and resets on disconnect or resource restart. Shared readings preserve the original results.

80 curated outcomes in eight thematic groups. Original outcome IDs are preserved (nonconsecutive); weights for removed IDs are ignored.
