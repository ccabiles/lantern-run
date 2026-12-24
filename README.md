# Lantern Run

An isometric four-stage obstacle-course game in one file, `index.html`. No build step.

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

## Tournament

2 to 30 players take turns on one device. The roster and any unfinished tournament are kept in
`localStorage`, so it can be resumed later in the same browser. Tournament times go into that
browser's high scores, not the online table.
