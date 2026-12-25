Shiren the Wanderer GB: Monster of Moonlight Village - Changes

This patch optimizes the game's internal code. It fixes critical bugs, removes unnecessary
action recording, and makes the game respond faster.
(Action recording: the game saves the player's actions so that a suspended game can be resumed.
When too many pile up, the gust of wind arrives.)

[Bug fixes]
- When an arrow from a tank-type monster hit a monster behind Shiren, the damage was calculated
  with Shiren's attack power. This is fixed.
- When money (ギタン, Gitan) kept in the inventory was used up by a Gaze's (ゲイズ) magic, a nameless empty slot
  was left behind, and using that slot froze the game. This is fixed.
- When a かさタヌキ (Kasa Tanuki) disguised as an item was used by a Gaze's magic, the game froze or
  an empty slot was left behind. This is fixed.
- If you pressed SELECT while hiding in a やりすごしのつぼ (hiding pot) or while asleep, the resumed game could
  differ from the saved one, for example in monster positions or the direction Shiren faces. This is fixed.

[New controls]
- Diagonal dash: hold START and B together and press a diagonal to dash in that direction.
  Up, down, left and right are ignored while you do this, so you never dash the wrong way.
- Shiren no longer turns toward a monster that attacks him. He keeps facing the way he was facing.
- Pressing START turns Shiren toward an enemy, ally or villager on an adjacent tile (diagonals included).
  This feature comes from Shiren GB2.
  If there are several, each press of START alternates between cancelling and finding the next one.
- You can measure distances on the SELECT map. Press the D-pad to draw a line one tile at a time from Shiren's
  position. The number of tiles drawn horizontally (X) and vertically (Y) is shown at the top left.
  Going back the way you came erases the line, and closing the map removes all lines.

[Speed improvements]
- Walking and dashing are faster on floors with many monsters.
- The first step starts sooner after you press the D-pad.
- Walking stutters less.
- The game reacts sooner to a direction pressed in advance while attacking or walking.
- Loading is shorter when changing floors and when resuming a saved game.
- The map, menus and item list open and close faster.

[Gust of wind]
- The gust arrives when too much action recording piles up on one floor. The following meaningless actions
  are no longer recorded, so the gust arrives a little later:
  opening a menu and just closing it, pressing START and cancelling without changing direction,
  the extra "stop" that was recorded when you released the button after walking or attacking,
  and continuing to walk into a wall.
- If you change direction several times with START, only the last direction is recorded.
- Repeatedly walking in the same direction, attacking or waiting in place is recorded in groups,
  so it takes up less space.

[How to use]
1. Drag the original ROM file onto shirengb-patcher.bat (Windows).
2. Choose a language by number (1 English, 2 Japanese, 3 Korean). Just press Enter to use your Windows language.
3. "OriginalName_patched.gb" is created in the same folder. The original ROM is not changed.

[About save files]
- To continue with your existing save, copy the save file (.sav) and rename the copy to "OriginalName_patched.sav".
- A game saved with the patched ROM cannot be resumed on the original ROM or on a ROM with an older version of this patch.
