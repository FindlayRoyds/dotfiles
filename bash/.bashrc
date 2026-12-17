# Homebrew on PATH for all bash shells, including non-interactive ones (e.g. agent tool shells)
for _brew in /opt/homebrew/bin/brew /usr/local/bin/brew /home/linuxbrew/.linuxbrew/bin/brew; do
    [ -x "$_brew" ] && eval "$("$_brew" shellenv)" && break
done
unset _brew

# If not running interactively, don't do anything
case $- in
    *i*) ;;
      *) return;;
esac

# Open fish shell when running interactively
if [ -z "$FISH_VERSION" ]; then
    for _fish in /opt/homebrew/bin/fish /usr/local/bin/fish /home/linuxbrew/.linuxbrew/bin/fish; do
        if [ -x "$_fish" ]; then
            exec "$_fish"
        fi
    done
fi
