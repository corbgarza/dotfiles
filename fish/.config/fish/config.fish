if test -e /home/linuxbrew/.linuxbrew/bin/brew
	eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
end

zoxide init fish | source
set -gx EDITOR $(which nvim)
set -gx VISUAL $(which nvim)
set -U fish_greeting ""
# Added by Antigravity CLI installer
set -gx PATH "/home/corbgarza/.local/bin" $PATH
#set -gx PATH $PATH:$HOME/.local/bin:$HOME/.config/fish

if set -q SSH_AUTH_SOCK
		set -e SSH_AUTH_SOCK
else
    eval (ssh-agent -c) > /dev/null
    set -Ux SSH_AUTH_SOCK $SSH_AUTH_SOCK
    set -Ux SSH_AGENT_PID $SSH_AGENT_PID
		ssh-add ~/.ssh/github > /dev/null
end

alias cfish="nvim ~/.config/fish/config.fish"
alias chypr="nvim ~/.config/hypr/hyprland.conf"
alias cnvim="nvim ~/.config/nvim/init.lua"
alias cytdlp="nvim ~/.config/yt-dlp/urls"
alias czsh="nvim ~/.zshrc"
alias dockerclean="docker system prune --all --volumes"
alias dockerup="docker compose up -d"
alias dockerdown="docker compose down"
alias dockup="docker compose up -d"
alias dockdown="docker compose down"
alias fzfl="sudo fzf -e -i -m --wrap --preview='bat {}' "
alias fzft="fzf -e -i -m --wrap --preview='bat {}'"
alias gacp="git add -A && git commit && git push"
alias sfish="source ~/.config/fish/config.fish"
alias treee="tree -a -C -I '.git'"


