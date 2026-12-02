# ~/.bash_profile — read by bash login shells only: ssh, tty login, `su -`.
#
# Bash reads exactly one of .bash_profile, .bash_login, .profile, so creating this
# file disables ~/.profile for every bash login. That is why the source below is
# not optional: without it, whatever the distro or an installer put in .profile
# stops being applied.
[ -s "$HOME/.profile" ] && . "$HOME/.profile"

# .profile chains to .bashrc on Debian and Ubuntu. Source it directly only when
# that did not happen, or the modules load twice — harmless for aliases and PATH,
# but it re-runs nvm and the direnv hook.
if [ -n "$BASH_VERSION" ] \
   && [ -z "${__BASHRC_LOADED:-}" ] \
   && [ -s "$HOME/.bashrc" ]; then
  . "$HOME/.bashrc"
fi
