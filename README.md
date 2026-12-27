# Lantern Run

An isometric four-stage obstacle-course game in one file, `index.html`. No build step.

Big screens along the course show live coverage: `film()` renders the real scene a second time through
a small camera and cuts between the angles in `SHOTS`. Crowd lines are in `SAY`, victory poses in `victory()`.

After a fall, `closeup()` shows the runner in the water. `showTape()` insets a slow-motion replay,
`JOKES` matches a reaction to each obstacle, and `pickSad()` decides how often guest acts (judges, seagull, fish, lifeguard) appear. Reactions are in `SADS` and `sadPose()`; the clock is
stopped while one plays.

## Host it on GitHub Pages

1. Push this folder to a repository.
2. Open Settings, then Pages. Deploy from a branch, choosing `main` and `/ (root)`.

## High scores

GitHub Pages serves files only, so the game cannot write scores back to the repository.

**In the browser (default).** Scores use `localStorage`. They survive reloads and new
versions, but each player sees only the scores from their own browser.

**Shared online table (optional).**

1. Create a project at supabase.com.
2. Run `supabase.sql` in its SQL editor.
3. Copy the project URL and the publishable (anon) key into `ONLINE` in `index.html`.

The publishable key is meant to be public; the database rules limit it to reading and
adding scores. Never commit a secret or `service_role` key, or a GitHub token.

Times are sent by the player's browser, so a determined person can fake one. Delete
bad rows in the Supabase table editor.

When a stage's course changes, give it a new id in `BID` in `index.html` and allow that id
in the database check, so times from different courses never share a table.

## Online rooms

Up to 30 people can play one knockout tournament from their own phones, tablets or laptops. The
host opens a room and shares its QR code, link or 5-letter code. Runs happen one at a time while
everyone else watches about 1.5 seconds behind.

Rooms use Supabase Realtime, so they need a project:

1. Create a free project at supabase.com.
2. In Realtime settings, make sure public access to channels is allowed.
3. Copy the project URL and the **publishable** key into `ONLINE` in `index.html`, then push.

The host can tick **Public room** to list it for anyone with the game, so nobody needs the code; it leaves the list when it is full
or has started. The host can also remove a player. **Head to head** can be played on two devices through a room for two.

The **Online room** button appears once both values are filled in. Rooms need no database tables;
`supabase.sql` is only for the shared high scores, which use the same two values.

- Keep the host's page open. A reload is fine, but the room stops if the host leaves.
- The host can skip a player who is away, or tick **I am only hosting** to run a big shared screen.
- Someone who joins after the start watches, and can play in the next tournament.
- Free projects pause after about a week of little use. Restart one from its dashboard.
- Watching costs about one message a second per device, counted against the monthly quota.
- Results come from each player's device, so rooms suit friends rather than prize events.

## Tournament on one device

2 to 30 players take turns on one device. The roster and any unfinished tournament are kept in
`localStorage`, so it can be resumed later in the same browser. Tournament times go into that
browser's high scores, not the online table.

## Practice and head to head

- **Practice** starts at any obstacle, with no clock and no scores.
- **Head to head** races two runners on two copies of the same stage at once, on a split screen. Race the computer (easy, medium or hard) or a second player on the same keyboard: A, D, W and S on the left, the arrow keys on the right.
