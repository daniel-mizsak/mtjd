# AGENTS.md

## Writing style

- Do not use semicolons. Write separate sentences.
  Within a list, place related guidance on an indented continuation line under the same bullet.
- Keep setup instructions impersonal.
  Use short imperatives for actions and neutral phrasing for explanations.
  Use the passive voice when the action matters more than who performs it.
- Preserve the personal tone of existing notes and warnings.
  Explain a step only when the reader needs the context to make a choice or avoid a mistake.

## Documentation

- Keep `README.md` focused on the project overview.
- Present setup instructions in execution order using short paragraphs.
- Use bold sparingly to highlight the main action or subject of a step.
- Refer to tools by name in prose.
  Use inline code for executable names, commands, file paths, setting names, and menu paths.
- Link directly to the relevant page.
- End the instruction introducing a command block with a colon.
  Use fenced code blocks with the appropriate language identifier.
- Group related commands together.
  Omit shell prompts so the commands can be copied directly.
- Check commands, paths, and working directories against the `Justfile`, scripts, and configuration for the target platform.

## Development

- Manage repository development dependencies through `devenv.nix`.
  Keep system-wide packages and configuration under `nix/`.
- When adding or moving dotfiles, update the corresponding symlinks.

## Verification

- After making changes, run `just prek` and ensure all checks pass.
  Use `devenv shell just prek` if the development environment is inactive.
- Review changes made automatically by formatters.
- Do not apply system configurations or run rebuild recipes without explicit permission.
