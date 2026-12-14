# Closedown

A cosy narrative game about the last winter of a regional teletext service, 1994.

## Nights 1 and 2 (rough, playable)

The game starts here: read three faxes, choose two and how to word them, add a picture, send the page to air and see the morning. On night 2 the same three people respond to what you did. All writing is placeholder.

The storyline for nights 3 to 7, and the rules the nights share, are in `docs/STORY.md`.

## Test

Plays every choice on nights 1 and 2 and checks that each morning reads in full, that every story fits on the page, that a picture does the same job as the kind wording, and that everyone ends night 2 with a standing:

    godot --headless --import
    godot --headless -s tests/story_test.gd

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
