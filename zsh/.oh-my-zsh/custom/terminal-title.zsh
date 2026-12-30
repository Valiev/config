# Some terminals advertise screen capabilities but print the title as text.
if [[ ( $TERM == screen* || $TERM == tmux* ) && -z $TMUX && -z $STY ]]; then
  DISABLE_AUTO_TITLE=true
fi
