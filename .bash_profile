umask 0077

if [ -d "$HOME/.config/environment.d" ]; then
  set -a
  for f in "$HOME/.config/environment.d"/*.conf; do
    [ -r "$f" ] && . "$f"
  done
  set +a
fi

if [ -f "$HOME/.bashrc" ]; then
  . "$HOME/.bashrc"
fi
