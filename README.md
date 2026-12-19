# Closedown

A cosy narrative game about the last winter of a regional teletext service, 1994.

## Nights 1 to 3 (rough, playable)

The game starts here: read three faxes, choose two and how to word them, add a picture, send the page to air and see the morning. On night 2 the same three people respond to what you did. Night 3 is a week later: what each of them sends depends on how they stand with the night desk after night 2. The writing on nights 1 and 2 is placeholder; night 3's is from `docs/STORY.md`.

The storyline for nights 3 to 7, and the rules the nights share, are in `docs/STORY.md`.

## Screenshots

Night 1, at the game's smallest size of 640 by 360, shown at twice that.

| | |
|---|---|
| ![The desk: three faxes, two picked, one left out](docs/screenshots/desk.png) | ![Composing the page: two stories, the picture prompt and a drawing of Pickle](docs/screenshots/compose.png) |
| The desk. Three came in and there is room for two. | The page, with Pickle drawn in the box. The green prompt comes off when the page goes to air. |
| ![The next morning: one line for each of the three](docs/screenshots/morning.png) | ![The opening screen with Carry on and Start again](docs/screenshots/opening.png) |
| The next morning. Irene is ringing. | Opening the game again after a morning. |

## Test

Plays every choice on nights 1 and 2 and checks that each morning reads in full, that every story fits on the page, that a picture does the same job as the kind wording, and that everyone ends night 2 with a standing:

    godot --headless --import
    godot --headless -s tests/story_test.gd

Night 3 has its own test. It starts from every combination of standings and checks each morning, that standings move by the rule, that the picture is Irene's alone, and that night 2 can lead to everything night 3 expects:

    godot --headless -s tests/night_three_test.gd

The third test drives the game's own screens through whole runs of nights 1 to 3, the way a player does: it presses the wordings, draws, sends the page, answers Irene's calls to the end, closes and reopens the game to carry on, and checks the save and the pages kept for each night. It also checks that every dialogue cue the game asks for exists:

    godot --headless -s tests/night_flow_test.gd

GitHub runs all three on every push and pull request (`.github/workflows/test.yml`).

## Saving

The run is saved to `user://closedown.save` after each morning, and the opening screen offers "Carry on". The save holds the next night, night 1's picks, the standings, the flags and every page that went to air. A save that cannot be read is renamed to `closedown.save.broken` and a new run starts.

## Week 1 spike

The drawing test is still there in `main.tscn` (open it and press F6).

One hard-coded page to test composing with finger, S Pen and mouse.

- Pick a colour and drag in the box to draw. **Rub out** erases.
- **Undo** takes back a stroke and **Clear** empties the box.
- **Send to air** hides the grid and shows the finished page.
- **Phone** plays a test call from Irene (`dialogue/irene.dialogue`), using [Dialogue Manager](https://github.com/nathanhoad/godot_dialogue_manager) 4.2.0.

Open `project.godot` in Godot 4.7.2 and press F5.

## Licence

MIT, see `LICENSE`. Two parts have their own terms: [Dialogue Manager](https://github.com/nathanhoad/godot_dialogue_manager) in `addons/dialogue_manager` (MIT, see its `LICENSE`) and the Bedstead font in `fonts` (public domain, see `fonts/README.md`).
