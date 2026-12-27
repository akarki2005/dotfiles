# dotfiles

My Mac setup. The real files live here, and [GNU Stow](https://www.gnu.org/software/stow/) links them into the home folder, where programs look for them.

Each top-level folder is one program. The path inside it is the path from home, so `starship/.config/starship.toml` is linked at `~/.config/starship.toml`.

## Set up a new Mac

1. Install [Homebrew](https://brew.sh), then run the commands it prints under "Next steps".

2. Clone this repo into your home folder:

   ```bash
   git clone https://github.com/akarki2005/dotfiles.git ~/.dotfiles
   ```

3. Install everything in the `Brewfile`:

   ```bash
   brew bundle --file ~/.dotfiles/Brewfile
   ```

4. Link the files:

   ```bash
   cd ~/.dotfiles && stow --no-folding */
   ```

   If Stow reports a conflict, that file already exists. Rename it and run the command again. Stow never overwrites it.

5. Sign in to GitHub. Choose SSH and let it create a key:

   ```bash
   gh auth login
   ```

   Then switch this repo to SSH, so you can push:

   ```bash
   git -C ~/.dotfiles remote set-url origin git@github.com:akarki2005/dotfiles.git
   ```

6. Copy private files from the old Mac, such as `~/.zshrc.local` and `~/.ssh/config`. This repo is public, so they are not in it.

7. Open a new terminal.

## Change something

- **Edit a file:** change it here or through its link. Both are the same file.
- **Add a file:** put it in a program's folder at its path from home, then repeat step 4.
- **Add an app:** add it to the `Brewfile`, then repeat step 3.
