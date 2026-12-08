# ~/.bash_profile: login shell configuration

# Read the interactive shell configuration too, so environment variables and
# aliases behave the same in login and non-login shells.
if [ -f "$HOME/.bashrc" ]; then
    . "$HOME/.bashrc"
fi
