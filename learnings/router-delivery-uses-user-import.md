# The router is delivered by an import in ~/.claude/CLAUDE.md, not a symlink
[delivery] An import in the user-level CLAUDE.md loads in every local session with no approval dialog; cloud sessions never read user-level files and only load the attached repo's CLAUDE.md.

Checked against the Claude Code docs on 2026-12-10 (code.claude.com/docs/en/memory and
/cloud-environments):

- `~/.claude/CLAUDE.md` loads in every session on the machine. An `@~/...` import inside it
  is exempt from the external-import approval dialog that project files trigger.
- A CLAUDE.md symlinked to a file outside the project is not documented. A symlink to a
  file in the same repo is. This repo's `CLAUDE.md` is such a symlink to `ROUTER.md`.
- Cloud sessions load only the attached repository's CLAUDE.md. User-level files, settings
  and hooks from the Mac do not apply. A cloud session on another repo does not see the
  router unless that repo's own CLAUDE.md carries the rules or the environment's setup
  script writes them.
- Verify what loaded with `/context all`.

Observed 2026-12-22: a cloud session attached to this repo loaded `CLAUDE.md` through the
symlink. HTML comments in the file were not passed to the session, so anything a session
must see cannot live in a comment. Not yet tested on the owner's Mac: run the probe in
`bin/setup-machine.sh` before trusting it.
