# Link settings.json directly, not via mkOutOfStoreSymlink

`claude/settings.json` is linked by a home-manager activation script (`ln -sf`) instead of `mkOutOfStoreSymlink`. The store-symlink hop breaks Claude Code's atomic writes to the file. Global skills and `CLAUDE.md` keep `mkOutOfStoreSymlink`, since Claude Code only reads them.
