
eval "$(/opt/homebrew/bin/brew shellenv)"

# Załaduj klucz SSH z hasłem z Keychain (bez pytania, jeśli hasło już zapisane)
ssh-add --apple-use-keychain ~/.ssh/id_rsa 2>/dev/null

# Load secrets (API keys etc.) from a file kept out of the dotfiles repo
[ -f "$HOME/.secrets" ] && source "$HOME/.secrets"
