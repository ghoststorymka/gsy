cat > ghostterm.sh << 'EOF'
#!/bin/bash
# GHOSTSTORY TERMINAL - versao final (bash real do Cygwin)
R=$'\e[31m'; G=$'\e[32m'; Y=$'\e[33m'; B3=$'\e[34m'; M=$'\e[35m'; C=$'\e[36m'; W=$'\e[97m'; D=$'\e[2m'; BD=$'\e[1m'; N=$'\e[0m'
HN=$(hostname); COLS=$(tput cols 2>/dev/null || echo 80); ROWS=$(tput lines 2>/dev/null || echo 24)
shopt -s expand_aliases
alias ls='ls --color=auto' ll='ls -lah --color=auto' la='ls -A --color=auto' grep='grep --color=auto' ..='cd ..' ...='cd ../..'

# ================= efeitos =================
cor(){ printf '\e[38;5;%sm' "$1"; }
slow(){ local s="$1" d="${2:-0.02}" i; for((i=0;i<${#s};i++)); do printf '%s' "${s:i:1}"; sleep "$d"; done; echo; }
glitch(){ local s="$1" i j out junk='#@%&$?!<>/\|01'
  for((j=0;j<6;j++)); do out=""; for((i=0;i<${#s};i++)); do (( RANDOM%3==0 )) && out+="${junk:RANDOM%${#junk}:1}" || out+="${s:i:1}"; done; printf '\r%s%s%s' "$R" "$out" "$N"; sleep 0.06; done
  printf '\r%s%s%s\n' "$R" "$s" "$N"; }
bar(){ local p=$1 w=${2:-30} col f i s=""; ((p>100))&&p=100; ((p<0))&&p=0
  if ((p<50)); then col=$G; elif ((p<80)); then col=$Y; else col=$R; fi
  f=$((p*w/100)); for((i=0;i<w;i++)); do ((i<f)) && s+="█" || s+="░"; done; printf '%s%s%s %3d%%' "$col" "$s" "$N" "$p"; }
barload(){ local p=$1 w=${2:-30} f i s=""; f=$((p*w/100)); for((i=0;i<w;i++)); do ((i<f)) && s+="█" || s+="░"; done; printf '%s%s%s %3d%%' "$C" "$s" "$N" "$p"; }
spin(){ local msg="$1" t="${2:-16}" i s='⠋⠙⠹⠸⠼⠴⠦⠧⠇⠏'; for((i=0;i<t;i++)); do printf '\r  %s%s%s %s' "$C" "${s:i%10:1}" "$N" "$msg"; sleep 0.05; done; printf '\r  %s[ OK ]%s %s\033[K\n' "$G" "$N" "$msg"; }
flick(){ local i; for i in 1 2 3; do printf '\033[?5h'; sleep 0.04; printf '\033[?5l'; sleep 0.07; done; }
revela(){ local l i=0; while IFS= read -r l; do cor $((196+i*6%36)); printf '%s%s\n' "$l" "$N"; i=$((i+1)); sleep 0.05; done; }
contador(){ local alvo=$1 i step; step=$((alvo/25+1)); for((i=0;i<alvo;i+=step)); do printf '\r  %sComandos reais detectados:%s %s%4d%s' "$D" "$N" "$BD$G" "$i" "$N"; sleep 0.03; done; printf '\r  %sComandos reais detectados:%s %s%4d%s\n' "$D" "$N" "$BD$G" "$alvo" "$N"; }

load(){ local -a names=("KERNEL" "SHELL" "COMANDOS" "REDE" "MEMORIA" "DISCO") v=(0 0 0 0 0 0); local k=${#names[@]} i d
  for((i=0;i<k;i++)); do echo; done
  while :; do d=0; printf '\033[%dA' $k
    for((i=0;i<k;i++)); do v[i]=$((v[i]+RANDOM%7+1)); ((v[i]>=100)) && { v[i]=100; d=$((d+1)); }; printf '\r  %s%-9s%s ' "$D" "${names[i]}" "$N"; barload ${v[i]} 38; echo; done
    ((d==k)) && break; sleep 0.04; done; }

matrix(){ local dur=${1:-8} cols=$COLS rows=$ROWS i r k end chars='01ABCDEF#@$%&*+<>ghost' len; len=${#chars}; local -a y; for((i=0;i<cols;i++)); do y[i]=$((RANDOM%rows)); done
  printf '\033[2J\033[?25l'; end=$((SECONDS+dur))
  while ((SECONDS<end)); do for((k=0;k<cols/2;k++)); do i=$((RANDOM%cols)); r=${y[i]}
      printf '\033[%d;%dH%s%s' $((r+1)) $((i+1)) "$W" "${chars:RANDOM%len:1}"
      ((r>0)) && printf '\033[%d;%dH%s%s' $r $((i+1)) "$G" "${chars:RANDOM%len:1}"
      ((r>9)) && printf '\033[%d;%dH ' $((r-9)) $((i+1))
      r=$((r+1)); ((r>=rows+9)) && r=0; y[i]=$r; done; sleep 0.015; done
  printf '\033[0m\033[2J\033[H\033[?25h'; }

relogio(){ local dur=${1:-10} end=$((SECONDS+dur)) t i j d line; declare -A F
  F[0]=" ███ |█   █|█   █|█   █| ███ "; F[1]="  █  | ██  |  █  |  █  | ███ "; F[2]=" ███ |█   █|  ██ | █   |█████"; F[3]="████ |    █| ███ |    █|████ "
  F[4]="█   █|█   █|█████|    █|    █"; F[5]="█████|█    |████ |    █|████ "; F[6]=" ███ |█    |████ |█   █| ███ "; F[7]="█████|    █|   █ |  █  |  █  "
  F[8]=" ███ |█   █| ███ |█   █| ███ "; F[9]=" ███ |█   █| ████|    █| ███ "; F[:]="     |  █  |     |  █  |     "
  printf '\033[2J\033[?25l'; while ((SECONDS<end)); do t=$(date +%H:%M:%S); printf '\033[3;1H'; cor $((17+SECONDS%6*36+RANDOM%5))
    for((j=0;j<5;j++)); do line="    "; for((i=0;i<${#t};i++)); do d=${t:i:1}; IFS='|' read -ra p <<< "${F[$d]}"; line+="${p[j]}  "; done; printf '%s\n' "$line"; done
    printf '%s\n    %s%s%s\n' "$N" "$D" "$(date '+%A, %d de %B de %Y')" "$N"; sleep 0.25; done; printf '\033[0m\033[2J\033[H\033[?25h'; }

fantasma(){ local x row=$((ROWS/2-2)) f=0 b; printf '\033[2J\033[?25l'
  for((x=1;x<COLS-8;x+=2)); do f=$((1-f)); ((f)) && b="'^^^'" || b="'~~~'"
    printf '\033[%d;%dH  .-.  \033[%d;%dH (o o) \033[%d;%dH | O | \033[%d;%dH %s ' $row $x $((row+1)) $x $((row+2)) $x $((row+3)) $x "$b"; sleep 0.02; done
  for((x=COLS-8;x>1;x-=2)); do f=$((1-f)); ((f)) && b="'^^^'" || b="'~~~'"
    printf '\033[%d;%dH%s  .-.  \033[%d;%dH%s (o o) \033[%d;%dH%s | O | \033[%d;%dH%s %s ' $row $x "$R" $((row+1)) $x "$R" $((row+2)) $x "$R" $((row+3)) $x "$R" "$b"; sleep 0.02; done
  printf '\033[0m\033[2J\033[H\033[?25h'; }

estrelas(){ local dur=${1:-8} end=$((SECONDS+dur)) x y c s='.+*oO'; printf '\033[2J\033[?25l'
  while ((SECONDS<end)); do x=$((RANDOM%COLS+1)); y=$((RANDOM%ROWS+1)); cor $((231-RANDOM%8)); printf '\033[%d;%dH%s' $y $x "${s:RANDOM%5:1}"
    x=$((RANDOM%COLS+1)); y=$((RANDOM%ROWS+1)); printf '\033[%d;%dH ' $y $x; sleep 0.008; done; printf '\033[0m\033[2J\033[H\033[?25h'; }

caveira(){ printf '%s' "$R"; revela <<'ART'
          _____
       .-'     '-.
      /   _   _   \
     |   (o) (o)   |
     |      ^      |
      \   \___/   /
       \_|_|_|_|_/
        |_|_|_|_|
ART
  printf '%s' "$N"; }

fogos(){ local dur=${1:-8} end=$((SECONDS+dur)) x y r i a px py; printf '\033[2J\033[?25l'
  while ((SECONDS<end)); do x=$((RANDOM%(COLS-20)+10)); y=$((RANDOM%(ROWS-8)+4)); a=$((RANDOM%200+20))
    for((r=1;r<=4;r++)); do for i in -1 0 1; do for j in -2 0 2; do px=$((x+j*r)); py=$((y+i*r)); cor $a; printf '\033[%d;%dH*' $py $px; done; done; sleep 0.07; done
    sleep 0.15; for((r=1;r<=4;r++)); do for i in -1 0 1; do for j in -2 0 2; do px=$((x+j*r)); py=$((y+i*r)); printf '\033[%d;%dH ' $py $px; done; done; done; done
  printf '\033[0m\033[2J\033[H\033[?25h'; }

# ================= dados reais =================
upt(){ local s; s=$(cut -d. -f1 /proc/uptime 2>/dev/null); [[ -n $s ]] || { uptime -p 2>/dev/null; return; }; printf '%dd %02dh %02dm %02ds' $((s/86400)) $((s%86400/3600)) $((s%3600/60)) $((s%60)); }
memkb(){ awk -v k="$1" '$1==k":"{print $2}' /proc/meminfo 2>/dev/null; }
cpuline(){ read -r _ a b c d _ < /proc/stat; CPU_T=$((a+b+c+d)); CPU_I=$d; }
cpuname(){ grep -m1 'model name' /proc/cpuinfo 2>/dev/null | cut -d: -f2- | sed 's/^ *//'; }

dados(){ local mt mf mu sp i
  mt=$(memkb MemTotal); mf=$(memkb MemFree); mt=${mt:-1}; mf=${mf:-0}; mu=$((mt-mf))
  echo; printf '%s' "$C$BD"; cat <<'ART'
   ___  ____ _____ ___    ____  _____ _     ___ _____ _____ _____
  |   \/  _ \_   _/ _ \  | __ )|  ___| |   / _ \_   _|__  /|__  /
  | |\/| | | || || | | | |  _ \| |_  | |  | | | || |   / /   / /
  | |  | |_| || || |_| | | |_) |  _| | |__| |_| || |  / /_  / /_
  |_|  |_|____/|_| \___/  |____/|_|   |_____\___/ |_| /____|/____|
ART
  printf '%s\n' "$N"
  printf '  %sUsuario   %s %s\n' "$Y" "$N" "$USER"
  printf '  %sHost      %s %s\n' "$Y" "$N" "$HN"
  printf '  %sSistema   %s %s\n' "$Y" "$N" "$(uname -srm)"
  printf '  %sCPU       %s %s (%s nucleos)\n' "$Y" "$N" "$(cpuname)" "$(nproc 2>/dev/null)"
  printf '  %sUptime    %s %s\n' "$Y" "$N" "$(upt)"
  printf '  %sShell     %s bash %s\n' "$Y" "$N" "${BASH_VERSION%%(*}"
  printf '  %sTerminal  %s %s (%sx%s)\n' "$Y" "$N" "${TERM:-?}" "$COLS" "$ROWS"
  printf '  %sProcessos %s %s\n' "$Y" "$N" "$(ps -e 2>/dev/null | wc -l)"
  printf '  %sComandos  %s %s\n' "$Y" "$N" "$(compgen -c | sort -u | wc -l)"
  printf '  %sData/hora %s %s\n' "$Y" "$N" "$(date)"
  printf '  %sPasta     %s %s\n\n' "$Y" "$N" "$PWD"
  printf '  %sMEMORIA%s ' "$D" "$N"; for i in 0 20 40 60 $((mu*100/mt)); do printf '\r  %sMEMORIA%s ' "$D" "$N"; bar $i 40; sleep 0.04; done; printf '  (%d MB de %d MB)\n' $((mu/1024)) $((mt/1024))
  df -P 2>/dev/null | awk 'NR>1 && $2>0 {print $6, $5+0, $3, $2}' | head -6 | while read -r mp pc us tt; do
    printf '  %sDISCO %-6s%s ' "$D" "${mp:0:6}" "$N"; for i in 0 $((pc/2)) $pc; do printf '\r  %sDISCO %-6s%s ' "$D" "${mp:0:6}" "$N"; bar $i 40; sleep 0.04; done; printf '  (%d GB)\n' $((tt/1048576)); done
  echo; for i in 0 1 2 3 4 5 6 7; do printf '  %s' "$(cor $((16+i*36+RANDOM%6)))"; printf '████████████'; done; echo "$N"; echo; }

sysmon(){ local dur=${1:-15} t0 i0 t1 i1 cpu mt mf mu pr w=40 k lc n; printf '\033[2J\033[?25l'; cpuline; t0=$CPU_T; i0=$CPU_I; n=0
  while ((n<dur)); do sleep 1; cpuline; t1=$CPU_T; i1=$CPU_I; cpu=$(( (t1-t0)>0 ? 100*((t1-t0)-(i1-i0))/(t1-t0) : 0 )); t0=$t1; i0=$i1
    mt=$(memkb MemTotal); mf=$(memkb MemFree); mt=${mt:-1}; mu=$(( (mt-${mf:-0})*100/mt ))
    printf '\033[H%s ═══ SYSMON ao vivo ═══  %s  (Ctrl+C para sair)%s\033[K\n\n' "$BD$C" "$(date +%T)" "$N"
    printf '  CPU  '; bar $cpu $w; echo; printf '  MEM  '; bar $mu $w; echo
    printf '  UP   %s   PROC %s   LOAD %s\033[K\n\n' "$(upt)" "$(ps -e 2>/dev/null | wc -l)" "$(cut -d' ' -f1-3 /proc/loadavg 2>/dev/null)"
    printf '%s  TOP PROCESSOS%s\033[K\n' "$Y" "$N"; ps -eW 2>/dev/null | head -12 | cut -c1-$((COLS-2)) | sed 's/^/  /'
    n=$((n+1)); done; printf '\033[0m\033[?25h\n'; }

cmds(){ local f=${1:-}; local list; list=$(compgen -c | sort -u); [[ -n $f ]] && list=$(grep -- "$f" <<< "$list")
  echo "${BD}${G}$(wc -l <<< "$list") comandos${N}${f:+ contendo '$f'}  ${D}(use: cmds PADRAO)${N}"; echo
  if command -v column >/dev/null 2>&1; then column -c "$COLS" <<< "$list"; else fmt -w "$COLS" <<< "$(tr '\n' ' ' <<< "$list")"; fi; }

banner(){ printf '%s' "$R"; cat <<'ART'
                 .-"      "-.
                /            \
               |              |
               |,  .-.  .-.  ,|
               | )(__/  \__)( |
               |/     /\     \|
               (_     ^^     _)
                \__|IIIIII|__/
                 | \IIIIII/ |
                 \          /
                  `--------`
ART
  printf '%s' "$BD$W"; cat <<'ART'
     ____ _   _  ___  ____ _____ ____ _____ ___  ______   __
    / ___| | | |/ _ \/ ___|_   _/ ___|_   _/ _ \|  _ \ \ / /
   | |  _| |_| | | | \___ \ | | \___ \ | || | | | |_) \ V /
   | |_| |  _  | |_| |___) || |  ___) || || |_| |  _ < | |
    \____|_| |_|\___/|____/ |_| |____/ |_| \___/|_| \_\|_|
ART
  printf '%s       T E R M I N A L   -   bash real do Cygwin%s\n' "$D" "$N"; }

cores(){ local i; for i in $(seq 16 231); do printf '\e[48;5;%sm  ' "$i"; ((((i-15)%36)==0)) && printf '%s\n' "$N"; done; printf '%s\n' "$N"; }

ajuda(){ echo "${BD}GHOSTSTORY TERMINAL${N} - todos os comandos do seu Cygwin funcionam (digite cmds para listar)"; echo
  printf '  %s%-12s%s %s\n' "$Y" dados "$N" "painel com dados reais do sistema (barras animadas)"
  printf '  %s%-12s%s %s\n' "$Y" sysmon "$N" "monitor ao vivo de CPU, memoria e processos  (sysmon 30)"
  printf '  %s%-12s%s %s\n' "$Y" cmds "$N" "lista e conta todos os comandos  (cmds grep)"
  printf '  %s%-12s%s %s\n' "$Y" matrix "$N" "chuva de codigo  (matrix 10)"
  printf '  %s%-12s%s %s\n' "$Y" relogio "$N" "relogio digital gigante  (relogio 20)"
  printf '  %s%-12s%s %s\n' "$Y" fantasma "$N" "fantasma atravessa a tela"
  printf '  %s%-12s%s %s\n' "$Y" estrelas "$N" "ceu estrelado"
  printf '  %s%-12s%s %s\n' "$Y" fogos "$N" "fogos de artificio"
  printf '  %s%-12s%s %s\n' "$Y" caveira "$N" "caveira em ASCII"
  printf '  %s%-12s%s %s\n' "$Y" banner "$N" "logo ASCII"
  printf '  %s%-12s%s %s\n' "$Y" cores "$N" "paleta de 216 cores"
  printf '  %s%-12s%s %s\n' "$Y" "ll la .." "$N" "aliases uteis"
  echo "${D}Tab completa | setas = historico | pipes, redirecionamento, variaveis, for/while, tudo funciona${N}"; }
help(){ ajuda; }

# ================= intro =================
intro(){ trap '' INT; clear; printf '\033[?25l'; local i m t l N_CMD; N_CMD=$(compgen -c | sort -u | wc -l)
  echo "${D}GhostBIOS v13.13  (C) 1986 Alamos Systems${N}"; sleep 0.2
  echo "${D}CPU: $(cpuname)  |  $(uname -sr)${N}"; sleep 0.2
  local mt; mt=$(memkb MemTotal); mt=${mt:-16384}
  for((i=0;i<=mt;i+=mt/30+1)); do printf '\r%sMemory Test: %9d KB%s' "$D" "$i" "$N"; sleep 0.01; done; printf '\r%sMemory Test: %9d KB%s  %sOK%s\n\n' "$D" "$mt" "$N" "$G" "$N"
  local boot=("OK|Kernel $(uname -r)" "OK|Host $HN" "OK|Usuario $USER" "OK|Montando $(df -P / 2>/dev/null | awk 'NR==2{print $1}') em /" "OK|Shell bash ${BASH_VERSION%%(*}" "OK|Processos em execucao: $(ps -e 2>/dev/null | wc -l)" "OK|Uptime $(upt)" "OK|Carregando aliases e completions" "WARN|Modo sem restricoes: comandos reais")
  for m in "${boot[@]}"; do t=${m%%|*}; l=${m#*|}; case $t in OK) printf '[ %sOK%s ] %s\n' "$G" "$N" "$l";; WARN) printf '[%sWARN%s] %s\n' "$Y" "$N" "$l"; printf '\a';; esac; sleep 0.14; done
  echo; spin "Indexando binarios em PATH" 22; spin "Carregando readline e historico" 14; spin "Calibrando interface" 14; echo
  load; echo; contador "$N_CMD"; sleep 0.8
  matrix 3; flick
  clear; echo; banner | while IFS= read -r l; do printf '%s\n' "$l"; sleep 0.03; done; echo; sleep 0.6
  slow "  Bem-vindo, ${BD}$USER${N}@${BD}$HN${N}.  ${G}$N_CMD${N} comandos reais prontos." 0.02
  slow "  Digite ${Y}help${N} para ver os extras. Tente ${Y}dados${N}, ${Y}sysmon${N}, ${Y}matrix${N}." 0.02; echo; }

# ================= seguranca =================
perigoso(){ [[ $1 =~ (^|[|\;\&[:space:]])(rm|dd|mkfs[.a-z0-9]*|shred|wipefs|fdisk|format|shutdown|reboot|halt|poweroff|mkswap)([[:space:]]|$) ]] || [[ $1 =~ (chmod|chown)[[:space:]]+-[a-zA-Z]*R ]] || [[ $1 =~ \>[[:space:]]*/dev/(sd|hd) ]] || [[ $1 =~ :\(\)[[:space:]]*\{ ]]; }

# ================= loop principal =================
main(){
  trap 'printf "\033[?25h\033[0m"' EXIT
  [[ $1 == --rapido ]] || intro
  printf '\033[?25h'; trap 'echo' INT
  set -o history; HISTFILE="$HOME/.ghostterm_history"; history -r 2>/dev/null
  local line st=0 ps1 hora ok
  while true; do
    hora=$(date +%H:%M:%S); ((st==0)) && ok=$'\001'$G$'\002' || ok=$'\001'$R$'\002'
    ps1=$'\001'$G$'\002┌─['$'\001'$W$'\002'$hora$'\001'$G$'\002]─['$'\001'$C$'\002'"$USER"$'\001'$R$'\002@'$'\001'$C$'\002'"$HN"$'\001'$G$'\002]─['$'\001'$Y$'\002'"${PWD/#$HOME/~}"$'\001'$G$'\002]'$'\n'"${ok}└─▶ "$'\001'$N$'\002'
    IFS= read -e -r -p "$ps1" line; rc=$?
    if (( rc>128 )); then echo; continue; elif (( rc!=0 )); then echo; line=exit; fi
    [[ -z "${line// }" ]] && continue
    history -s "$line"
    if perigoso "$line"; then
      printf '%s  Comando perigoso detectado: %s%s\n' "$R" "$line" "$N"; IFS= read -r -p "  Digite SIM para executar: " rc2
      [[ $rc2 == SIM ]] || { echo "  ${D}cancelado.${N}"; continue; }
    fi
    if [[ $line == exit || $line == logout || $line == sair ]]; then history -w 2>/dev/null; slow "${R}  encerrando sessao... ate logo, $USER.${N}" 0.03; exit 0; fi
    eval "$line"; st=$?
  done
}
main "$@"
EOF
chmod +x ghostterm.sh
sed -i 's/\r$//' ghostterm.sh
