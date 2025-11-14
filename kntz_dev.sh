#!/bin/sh

cd ~/.docs/py3/knutz

source  ~/.docs/py3/knutz/env/bin/activate

#This names the session

SESSION="knutz_dev"

if tmux has-session -t $SESSION 2>/dev/null; then

	notify-send  "Session $SESSION already exists. Attaching to it."

    tmux attach-session -t $SESSION 
else
	notify-send "Creating New $SESSION"

	tmux new-session -d -s $SESSION htop

	# Name first window
	tmux rename-window -t 1 'htop'
	# Create and setup pane for text editing
	tmux new-window -t $SESSION:2 -n 'Nvim' "nvim ."

fi

tmux attach-session -t $SESSION 
