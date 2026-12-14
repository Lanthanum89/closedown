# Closedown

## Releasing on itch.io

Not done yet. Check every item before the first upload.

### Web build
- Godot 4 exports to the web only with the Compatibility renderer (`rendering/renderer/rendering_method="gl_compatibility"`). Forward+ and Mobile won't run in a browser.
- Add a Web export preset with **Thread Support off** (Godot 4.3+). The build then doesn't need SharedArrayBuffer or cross-origin isolation, so it runs on itch.io and GitHub Pages without header tricks. If threads are ever turned on, tick itch.io's "SharedArrayBuffer support" box on the upload, and expect some browsers to still refuse.
- Godot 4 can't export C# projects to the web. Keep the project GDScript-only and don't enable .NET.
- Set the export path to `build/web/index.html`. itch.io wants a zip with `index.html` at its root, not inside a folder.
- On the itch.io upload, tick "This file will be played in the browser", set the viewport size to match the project, turn on the fullscreen button, and tick "Mobile friendly" if touch works.
- Browsers block audio until the first click or tap. Don't rely on sound playing before the player has touched anything.
- `user://` in a browser is IndexedDB for that site and browser. Saves survive reloads but not a cleared cache or a switch to another browser, and itch.io serves the game from its own domain, so saves aren't shared with a GitHub Pages copy.
- Test the exported build in Chrome and Firefox, and on a tablet, before uploading. The editor preview isn't the same thing.

### Android APK
- Sign every release with the same keystore. Android refuses to install an update over an APK signed with a different key, and Godot's default debug keystore is different on every machine, so a build from another computer or CI won't update the old one.
- Use a release keystore for anything public. Never commit it or its password: keep the file outside the repo, or gitignore it, and the password in a password manager.

### Uploading
- By hand is fine for occasional releases.
- To automate it, use itch.io's `butler` CLI from a GitHub Action, e.g. `butler push build/web lanthanum89/<game>:html5` and `butler push build/<game>.apk lanthanum89/<game>:android`. Keep the API key in a repository secret named `BUTLER_API_KEY`. Never put it in the workflow file.

### Credits
- Distributing a build is distributing the code, so third-party licence notices go with it. Put them on the itch.io page as well as in the repo.

### Closedown specifics
- Already on the Compatibility renderer, so the web build is mostly a new export preset.
- `addons/dialogue_manager/DialogueManager.cs` is an optional C# wrapper. The game uses GDScript, so it doesn't block a web export. Don't add a `.csproj`.
- Credit Dialogue Manager (MIT, Nathan Hoad) and the Bedstead font (public domain, Ben Harris) on the itch.io page.
- The S Pen and finger drawing need testing in a mobile browser: pressure and palm rejection can behave differently from the Android build.
- Writing is still placeholder. Decide whether a public build should wait for real text.
