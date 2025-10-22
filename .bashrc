# =========================== In the name of God =========================

cd ~
clear
#echo "                		                  In the name of GOD"
export DISPLAY=:0
shopt -s extglob
shopt -s direxpand

#========================== aliases added by me ==========================

alias vib='vi ~/.bashrc'
alias cdsh='cd /mnt/d/'
alias lsa='ls -a'
alias ccc='clear'
alias ..='cd ..'
alias sudo='sudo '
alias inst='sudo apt-get install'
alias rmr='rm -r'
alias cdo='cd ~/documents/orca'
alias cds='cd ~/documents/scripts'
alias cdd='cd ~/documents'
alias cddoc='cd /mnt/c/Users/Mostafa/MyDocuments'
alias aa='cd -'
alias chowner='sudo chown -hR' # changes the owner of a directory and all of its subdirs
alias lss='ls -sh'
alias sedi='sed -i'
alias lsl='ls -lah'
alias ss18='ssh qsm@172.16.65.18'
alias rakhsh='ssh motavakoli@login3.nhpcc.iut.ac.ir'
alias nas='nasm -felf64 *.asm'
alias lslah='ls -lah'
alias qsm='ssh qsm'
alias ipm='ssh ipm'
alias ipm2='ssh ipm2'
alias rak='ssh rakhsh'
alias docms='scp cms:mohammad/wien.tar .'
alias resuu='rsync --partial --progress --rsh=ssh cms:mohammad/wien.tar wien.tar' #scr dist
alias cdg='cd ~/documents/gaussian'
alias upg='sudo apt-get update && sudo apt-get upgrade'
alias duss='du -hcs * | sort -h'
alias dus='du -chs'
alias sa='ssh sa'
alias cms='ssh cms'
alias ndcms='ssh ndcms'
alias syn='sudo synaptic'
alias ddd='dftb+ 2>&1 | tee stdout'
alias ddj='dftb+ -j4 2>&1 | tee stdout'
alias cp='cp -r'
alias ddo=' /home/mostafa/software/thoms-dftb/bin/dftb+'
alias vix='vi EXC.DAT'
alias cddes='cd $desdir'
alias ejcon='chmod +x'
alias tas='tail -20 stdout'
alias mdf='mdftb 2>&1 | tee stdout'
alias countfiles='ls -1 | wc -l'
alias vi='vim'
alias qq='htop'
alias tog='tail -f *.log'
alias g16='$GAUSS_EXEDIR/g16'
alias ggg='nohup g16 *.gjf &'
alias cdmd='cd /mnt/c/Users/Mostafa/MyDocuments'
alias vij='vi *.gjf'
alias vlog='vi *.log'
alias isrug='cmp *.log*'

#*******************************************************************************************

# ========================== PATHs added by me ===================

export PATH=.:$PATH:~/documents/scripts/executables:/home/mostafa/software/dftbplus/_build/_install/bin:/home/mostafa/software/orca-4.2.0:/home/mostafa/software/mdftbp:/home/mostafa/software/multiDFTB:/home/mostafa/documents/scripts/executables:/usr/local/bin/gaussian/g16:/home/mostafa/.local/bin
export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:/home/mostafa/software/openmpi-3.1.4/lib:/home/mostafa/software/dftbplus/_build/_install/lib:/home/mostafa/software/orca-4.2.0
export MPI_PATH=/home/mostafa/software/openmpi-3.1.4/bin

#******************************************************************

# =============== variables =====================
#export shdir=/mnt/c/Users/Mostafa/Documents/linux/shared
export shdir=/mnt/d/Documents/linux/shared
export desdir=/mnt/c/Users/Mostafa/Desktop
export tddir=/home/mostafa/software/dftbplus/test/prog/dftb+/timedep

#=========================== functions ===========================
cpdes (){
 cp "$1" /mnt/c/Users/Mostafa/Desktop
}

 coxz (){
 tar -cf - "$1" | xz -c - > "$1".tar.xz
        }
 

 resu () {
 rsync --partial --progress --rsh=ssh cms:mohammad/"$1" "$1"  #src dit
         }
 
 toqsm () {
 scp "$1" qsm:/home/qsm/mtavakoli/Documents/transport
        } 
 
 toipm () {
if [ -e "$1" ] 
 then scp $1 ipm:/share/users/mtavakoli/transport
 elif [ -e "$2" ]
 then scp $2 ipm:/share/users/mtavakoli/transport 
 elif [ -e "$3" ]
 then scp $3 ipm:/share/users/mtavakoli/transport
 elif [ -e "$4" ]
 then scp $4 ipm:/share/users/mtavakoli/transport
 elif [ -e "$5" ]
 then scp $5 ipm:/share/users/mtavakoli/transport
fi       }
 
# tosa () {
# scp "$1" sa:/home/mostafa/documents/transport/
#          }
  
 torak () {
 scp "$1" rakhsh:/home/motavakoli/wrkdir/Documents/transport
          }
 
 toipm2 () {
 scp "$1" ipm2:/share/users/mtavakoli2/transport
           }
 frqsm () {
 scp qsm:/home/qsm/mtavakoli/Documents/transport/"$1" .
          }

 frcms () {
 scp cms:/home/cmsgroup/tavakoli/"$1" .
          }


 fripm () {
 scp ipm:/share/users/mtavakoli/transport/"$1" .
          }
 
 frrak () {
 scp rakhsh:/home/motavakoli/wrkdir/Documents/transport/"$1" .
          } 
 fripm2 () {
 scp ipm2:/share/users/mtavakoli2/transport/"$1" .
           }

 frsa () {
 for i in $@; do 
 scp sa:/home/mostafa/documents/transport/"$i" .
 done;
 }
tocms () {
 scp "$1"  cms:/home/cmsgroup/tavakoli/
}

tosa () {
 scp "$1" sa:/home/mostafa/documents/transport
          }

#****************************************************************


#clear
# ~/.bashrc: executed by bash(1) for non-login shells.
# see /usr/share/doc/bash/examples/startup-files (in the package bash-doc)
# for examples

# If not running interactively, don't do anything
case $- in
    *i*) ;;
      *) return;;
esac

# don't put duplicate lines or lines starting with space in the history.
# See bash(1) for more options
HISTCONTROL=ignoreboth

# append to the history file, don't overwrite it
shopt -s histappend

# for setting history length see HISTSIZE and HISTFILESIZE in bash(1)
HISTSIZE=1000
HISTFILESIZE=2000

# check the window size after each command and, if necessary,
# update the values of LINES and COLUMNS.
shopt -s checkwinsize

# If set, the pattern "**" used in a pathname expansion context will
# match all files and zero or more directories and subdirectories.
#shopt -s globstar

# make less more friendly for non-text input files, see lesspipe(1)
[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

# set variable identifying the chroot you work in (used in the prompt below)
if [ -z "${debian_chroot:-}" ] && [ -r /etc/debian_chroot ]; then
    debian_chroot=$(cat /etc/debian_chroot)
fi

# set a fancy prompt (non-color, unless we know we "want" color)
case "$TERM" in
    xterm-color|*-256color) color_prompt=yes;;
esac

# uncomment for a colored prompt, if the terminal has the capability; turned
# off by default to not distract the user: the focus in a terminal window
# should be on the output of commands, not on the prompt
#force_color_prompt=yes

if [ -n "$force_color_prompt" ]; then
    if [ -x /usr/bin/tput ] && tput setaf 1 >&/dev/null; then
	# We have color support; assume it's compliant with Ecma-48
	# (ISO/IEC-6429). (Lack of such support is extremely rare, and such
	# a case would tend to support setf rather than setaf.)
	color_prompt=yes
    else
	color_prompt=
    fi
fi

if [ "$color_prompt" = yes ]; then
    PS1='${debian_chroot:+($debian_chroot)}\[\033[35m\] \u@Laptop\[\033[00m\]:\[\033[01;34m\]\W\[\033[00m\]\$ '
else
    PS1='${debian_chroot:+($debian_chroot)}\u@\h:\W\$ '
fi
unset color_prompt force_color_prompt

# If this is an xterm set the title to user@host:dir
case "$TERM" in
xterm*|rxvt*)
    PS1="\[\e]0;${debian_chroot:+($debian_chroot)}\u@\h: \W\a\]$PS1"
    ;;
*)
    ;;
esac

# enable color support of ls and also add handy aliases
if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
    alias ls='ls --color=auto'
    #alias dir='dir --color=auto'
    #alias vdir='vdir --color=auto'

    alias grep='grep --color=auto'
    alias fgrep='fgrep --color=auto'
    alias egrep='egrep --color=auto'
fi

# colored GCC warnings and errors
#export GCC_COLORS='error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01:quote=01'

# some more ls aliases
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

# Add an "alert" alias for long running commands.  Use like so:
#   sleep 10; alert
alias alert='notify-send --urgency=low -i "$([ $? = 0 ] && echo terminal || echo error)" "$(history|tail -n1|sed -e '\''s/^\s*[0-9]\+\s*//;s/[;&|]\s*alert$//'\'')"'

# Alias definitions.
# You may want to put all your additions into a separate file like
# ~/.bash_aliases, instead of adding them here directly.
# See /usr/share/doc/bash-doc/examples in the bash-doc package.

if [ -f ~/.bash_aliases ]; then
    . ~/.bash_aliases
fi

# enable programmable completion features (you don't need to enable
# this, if it's already enabled in /etc/bash.bashrc and /etc/profile
# sources /etc/bash.bashrc).
if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi

#================== LS_COLORS  =========================

# to remove green background simply change the 'ow' and make it the same as di

LS_COLORS='rs=0:di=01;34:ln=01;36:mh=00:pi=40;33:so=01;35:do=01;35:bd=40;33;01:cd=40;33;01:or=40;31;01:mi=00:su=37;41:sg=30;43:ca=30;41:tw=30;42:ow=34;01:st=37;44:ex=01;32:*.tar=01;31:*.tgz=01;31:*.arc=01;31:*.arj=01;31:*.taz=01;31:*.lha=01;31:*.lz4=01;31:*.lzh=01;31:*.lzma=01;31:*.tlz=01;31:*.txz=01;31:*.tzo=01;31:*.t7z=01;31:*.zip=01;31:*.z=01;31:*.Z=01;31:*.dz=01;31:*.gz=01;31:*.lrz=01;31:*.lz=01;31:*.lzo=01;31:*.xz=01;31:*.bz2=01;31:*.bz=01;31:*.tbz=01;31:*.tbz2=01;31:*.tz=01;31:*.deb=01;31:*.rpm=01;31:*.jar=01;31:*.war=01;31:*.ear=01;31:*.sar=01;31:*.rar=01;31:*.alz=01;31:*.ace=01;31:*.zoo=01;31:*.cpio=01;31:*.7z=01;31:*.rz=01;31:*.cab=01;31:*.jpg=01;35:*.jpeg=01;35:*.gif=01;35:*.bmp=01;35:*.pbm=01;35:*.pgm=01;35:*.ppm=01;35:*.tga=01;35:*.xbm=01;35:*.xpm=01;35:*.tif=01;35:*.tiff=01;35:*.png=01;35:*.svg=01;35:*.svgz=01;35:*.mng=01;35:*.pcx=01;35:*.mov=01;35:*.mpg=01;35:*.mpeg=01;35:*.m2v=01;35:*.mkv=01;35:*.webm=01;35:*.ogm=01;35:*.mp4=01;35:*.m4v=01;35:*.mp4v=01;35:*.vob=01;35:*.qt=01;35:*.nuv=01;35:*.wmv=01;35:*.asf=01;35:*.rm=01;35:*.rmvb=01;35:*.flc=01;35:*.avi=01;35:*.fli=01;35:*.flv=01;35:*.gl=01;35:*.dl=01;35:*.xcf=01;35:*.xwd=01;35:*.yuv=01;35:*.cgm=01;35:*.emf=01;35:*.ogv=01;35:*.ogx=01;35:*.aac=00;36:*.au=00;36:*.flac=00;36:*.m4a=00;36:*.mid=00;36:*.midi=00;36:*.mka=00;36:*.mp3=00;36:*.mpc=00;36:*.ogg=00;36:*.ra=00;36:*.wav=00;36:*.oga=00;36:*.opus=00;36:*.spx=00;36:*.xspf=00;36:'

export LS_COLORS

#******************************************************************

# =================== Added for X server identificaion ====================

export DISPLAY=:0
#export DISPLAY=localhost:0

# *************************************************************************

#==================Added for Gaussian===================

export g16root=/usr/local/bin/gaussian
export GAUSS_SCRDIR=$g16root/gscr
export GAUSS_EXEDIR=$g16root/g16

#=======================================================



#================== added for orca =====================

#orca_path=/home/mostafa/software/orca-4.2.0
#openmpi_path=/home/mostafa/software/openmpi-3.1.4
#
#ooobbb() {
#  for file1 in "$@"; do
#    "${orca_path}/orca" "$file1" | tee "${file1%.*}.out" ; 
#  done; }
#ooo() {
#  for file1 in *.inp ; do
#    "${orca_path}/orca" "$file1" | tee "${file1%.*}.out" ; 
#  done; }
#
#
#alias orca='${orca_path}/orca '
#alias out="less *.out"
#alias vout='vi *.out'
#alias taf='tail -f *.out'
# 
#

#if [[ ! -x "${orca_path}/orca" ]]; then
#  echo "ORCA not found." >&2
#  return 1
#fi
#if [[ ! -d "${openmpi_path}/lib" ]]; then
#  echo "OpenMPI 2.0.2 not installed." >&2
#  return 2
#fi
#if [[ ! ${PATH} =~ ${openmpi_path} ]]; then
#  export PATH="${openmpi_path}/bin":$PATH
#fi
#if [[ ! ${LD_LIBRARY_PATH} =~ ${orca_path} ]]; then  
#  export LD_LIBRARY_PATH=${LD_LIBRARY_PATH+"${LD_LIBRARY_PATH}:"}${orca_path}
#fi
#if [[ ! ${LD_LIBRARY_PATH} =~ "${openmpi_path}/lib" ]]; then  
#  export LD_LIBRARY_PATH=${LD_LIBRARY_PATH+"${LD_LIBRARY_PATH}:"}"${openmpi_path}/lib"
#fi
#
# ==================================================================================



#=============================== colors ==================================

#Blue = 34
#Green = 32
#Light Green = 1;32
#Cyan = 36
#Red = 31
#Purple = 35
#Brown = 33
#Yellow = 1;33
#white = 1;37
#Light Grey = 0;37
#Black = 30
#Dark Grey= 1;30
#31  = red
#32  = green
#33  = orange
#34  = blue
#35  = purple
#36  = cyan
#37  = grey
#90  = dark grey
#91  = light red
#92  = light green
#93  = yellow
#94  = light blue
#95  = light purple
#96  = turquoise

#**************************************************************************


#===================== styles [style;color]================================

#0   = default colour
#1   = bold
#4   = underlined
#5   = flashing text
#7   = reverse field
#40  = black background
#41  = red background
#42  = green background
#43  = orange background
#44  = blue background
#45  = purple background
#46  = cyan background
#47  = grey background
#100 = dark grey background
#101 = light red background
#102 = light green background
#103 = yellow background
#104 = light blue background
#105 = light purple background
#106 = turquoise background

#******************************************************************

#=================== example of colore and style =================

#di=1;4;31;42
#in your LS_COLORS variable would make directories appear in bold underlined red text with a green background!

#******************************************************************

#=========================== Added for Gaussian ==========================

#export g16root=/home/Mostafa/Software/Gaussian
#export GAUSS_EXEDIR=$g16root/g16
#export GAUSS_SCRDIR=$g16root/scr

#========================== End of Added for Gaussian ====================




# ============================= Usefull commands ========================================== 
# rm -r -v !("f"|"dsf") : removes everything exept f and dsf

# sed -n n1,n2p file1 > file2 : copies from line n1 to line n2 of file1 to file2


# ps --> shows running processes,    lscpu --> shows CPUs informations
# sed -i -e 's/first/sec/g' filename :   replacess all 'first' with 'sec' in file 'filename'
# sed -i '23isec' filename :  adds 'sec' to 23rd line of file 'filename'
# sed -i '3d' fileName.txt :   remove the third line
# sed -i '/awk/d' filename.txt :  Remove the line containing the string "awk," 
# sed -i '$d' filename.txt :   remove the last line 
# sed -i '/^$/d' filename.txt ; sed -i '/./!d' filename.txt  :   remove all empty lines 
# sudo apt-get build-dep sofware-name :  will install all dependacies of a software
# ssh-keygen    : makes an id-rsa to use to ssh without entering pass
# ssh-copy-id -i user@host   : exports th id made by ssh-keygen to the server


#To see all the files the package installed onto your system, do this:
#dpkg-query -L <package_name>


# ******************************************************************************************









# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/home/mostafa/software/anaconda3/bin/conda' 'shell.bash' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/home/mostafa/software/anaconda3/etc/profile.d/conda.sh" ]; then
        . "/home/mostafa/software/anaconda3/etc/profile.d/conda.sh"
    else
        export PATH="/home/mostafa/software/anaconda3/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<

