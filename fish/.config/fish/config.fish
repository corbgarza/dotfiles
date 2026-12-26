if test -e /home/linuxbrew/.linuxbrew/bin/brew
	eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
end

zoxide init fish | source
set -gx EDITOR $(which nvim)
set -gx VISUAL $(which nvim)
set -U fish_greeting ""
# Added by Antigravity CLI installer
set -gx PATH "/home/corbgarza/.local/bin" $PATH

if set -q SSH_AUTH_SOCK
		set -e SSH_AUTH_SOCK &> /dev/null
else
    eval (ssh-agent -c) &> /dev/null
    set -Ux SSH_AUTH_SOCK $SSH_AUTH_SOCK
    set -Ux SSH_AGENT_PID $SSH_AGENT_PID
		ssh-add ~/.ssh/github &> /dev/null
end

alias nvimconfig="nvim ~/.config"
alias fzfl="sudo fzf -e -i -m --wrap --preview='bat {}' "
alias fzft="fzf -e -i -m --wrap --preview='bat {}'"
alias gacp="git add -A && git commit -m 'auto commit' && git push"
alias treee="tree -a -C -I '.git'"
