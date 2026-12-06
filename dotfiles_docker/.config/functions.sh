#!/bin/bash

# ---------------------------------------------------------------------------- #
#               ------- General ------
# ---------------------------------------------------------------------------- #

# Add extension $1 to all files without any extension in the current directory
function add-ext { find . -type f -not -name "*.*" -exec mv "{}" "{}"."$1" \;; }

# Print only column x of output
function col { awk -v col="$1" "{print $col}"; }

# Create $2 copies of file $1
function cp-n {
  EXT="${1##*.}"
  FILENAME="${1%.*}"
  for i in $(seq 1 "$2"); do cp "$1" "${FILENAME}${i}.${EXT}"; done
}

# Base64 decoding
function dec { echo "$1" | base64 --decode; }

# Execute $@ command in all the subdirectories
function exec-sub { find . -maxdepth 1 -mindepth 1 -type d -execdir echo {} \; -execdir $@ {} \; -execdir echo \;; }

# List files with a certain depth
function lsdp { find . -maxdepth "$1" -ls -path "./.git*" -prune; }

# Make directory $1 and then cd inside
function mkcd {
  mkdir -p "$1"
  cd "$1" || return
}

# Replace separator in CSV file from ';' to ','
function sep { find . -name '*.csv' -exec sed -i 's/;/,/g' {} \;; }

# Tail with continuous monitoring of a given file with syntax highlighting
function tailc { tail -f "$1" | batcat -l log --paging=never; }

# Update all packages
function up {
  sudo apt update --yes && sudo apt upgrade --yes
  brew upgrade --yes
}

# Clean up
function cl {
  sudo apt autoremove --yes
  sudo apt clean --yes
  brew cleanup
}

# Online cheatsheet
function cheatsheet { curl cheat.sh/"$1"; }

# Weather
function weather { curl wttr.in/"$1"; }

# ---------------------------------------------------------------------------- #
#               ------- Bitwarden CLI ------
# ---------------------------------------------------------------------------- #
function bitwarden-create-session-fn {
  echo 'Syncing with Bitwarden vault...'
  bw sync
  # Prompt for the Bitwarden password securely
  echo -n 'Enter your password: '
  read -s BW_PASSWORD
  echo
  export BW_PASSWORD
  # Run the unlock command and set BW_SESSION
  BW_SESSION=$(bw unlock --passwordenv BW_PASSWORD --raw)
  # Check if the command succeeded
  if [ $? -eq 0 ]; then
    export BW_SESSION
    echo 'BW_SESSION set successfully.'
  else
    echo 'Failed to set BW_SESSION. Please check your password or Bitwarden setup.'
  fi
  # Unset the password variable for security
  unset BW_PASSWORD
}

function bitwarden-login-fn {
  # Prompt for the Bitwarden client id and secret securely
  echo -n 'Enter your Bitwarden client ID: '
  read -s BW_CLIENTID
  echo
  echo -n 'Enter your Bitwarden client secret: '
  read -s BW_CLIENTSECRET
  echo
  export BW_CLIENTID
  export BW_CLIENTSECRET
  # Run the login command
  bw login --apikey
  # Unset the API credentials variables for security
  unset BW_CLIENTID
  unset BW_CLIENTSECRET
}

function bitwarden-open-fn {
  bitwarden-login-fn
  bitwarden-create-session-fn
}

# ---------------------------------------------------------------------------- #
#               ------- Docker ------
# ---------------------------------------------------------------------------- #
function docker-exec-fn { docker exec -it "$1" "${2:-bash}"; }
function docker-fn { docker "$@"; }
function docker-image-dupes-fn() {
  docker-image-repositories-fn | awk 'NR==1 { print; next }
              { c[$2]++; l[NR]=$0; r[NR]=$2 }
              END { for (i=2; i<=NR; i++) if (c[r[i]] > 1) print l[i] }'
}
function docker-image-repositories-fn() {
  {
    printf 'IMAGE ID\tREPOSITORY\tTAG\tSIZE\tCREATED\tCONTAINERS\n'
    docker images --format '{{.ID}}\t{{.Repository}}\t{{.Tag}}\t{{.Size}}\t{{.CreatedSince}}\t{{.Containers}}' \
    | awk -F'\t' '
        $2 != "<none>" {
          r = $2
          n = split(r, p, "/")
          if (n == 1) r = "docker.io/library/" r
          else if (p[1] !~ /[.:]/ && p[1] != "localhost") r = "docker.io/" r
          print $1 "\t" r "\t" $3 "\t" $4 "\t" $5 "\t" $6
        }' \
    | sort -s -t$'\t' -k2,2
  } | column -t -s$'\t'
}
function docker-image-rm-dangling-fn {
    IMAGES=$(docker images --filter 'dangling=true' -q --no-trunc)
    [[ -n ${IMAGES} ]] && docker rmi ${IMAGES} || echo 'no dangling images.'
}
function docker-inspect-fn { docker inspect "$1"; }
function docker-ip-fn {
  echo 'IP addresses of all named running containers'
  for DOC in $(docker-names-fn)
  do
    IP=$(docker inspect --format='{{range.NetworkSettings.Networks}}{{.IPAddress}}{{end}}' "$DOC")
    OUT+=$DOC'\t'$IP'\n'
  done
  echo -e "$OUT" | column -t
  unset OUT
}
function docker-logs-fn { docker logs -f "$1"; }
function docker-names-fn {
	for ID in $(docker ps | awk "{print $1}" | grep -v 'CONTAINER')
	do
    docker inspect "$ID" | grep Name | head -1 | awk "{print $2}" | sed 's/,//g' | sed 's%/%%g' | sed 's/"//g'
	done
}
function docker-network-rm-fn { docker network rm "$1"; }
function docker-pull-fn { docker pull "$1"; }
function docker-rm-exited-fn { docker rm "$(docker ps --all -q -f status=exited)"; }
function docker-run-fn { docker run -it "$1" "$2"; }
function docker-stop-rm-fn { docker stop "$1"; docker rm "$1"; }
function docker-volume-rm-fn { docker volume rm "$1"; }
function docker-volume-rm-dangling-fn {
    VOLS=$(docker volume ls --filter 'dangling=true' -q)
    [[ -n ${VOLS} ]] && docker volume rm ${VOLS} || echo 'no dangling volumes.'
}

function docker-image-rm-fn { docker image rm "$@"; }
function docker-network-inspect-fn { docker network inspect "$1"; }
function docker-volume-inspect-fn { docker volume inspect "$1"; }

# ---------------------------------------------------------------------------- #
#               ------- Docker Compose ------
# ---------------------------------------------------------------------------- #
function docker-compose-fn { docker compose "$@"; }
function docker-compose-run-fn { docker compose run "$@"; }

# ---------------------------------------------------------------------------- #
#               ------- Doppler ------
# ---------------------------------------------------------------------------- #
doppler-scope-fn () {
  perform_reset=$1
  if [ "$perform_reset" = "reset" ]; then
    unset D_SCOPE
    unset DOPPLER_TOKEN
  else
    export D_SCOPE="$(find ~/code -maxdepth 2 | fzf)"
    export DOPPLER_TOKEN=$(doppler --scope "$D_SCOPE" configure get token --plain)
  fi
}

doppler-secret-get-fn () { doppler secrets get "$1"; }

# ---------------------------------------------------------------------------- #
#               ------- env ------
# ---------------------------------------------------------------------------- #
function load-env { export $(grep -v '^#' "$1" | xargs -d '\n'); }
function unload-env { unset $(grep -v '^#' "$1" | sed -E 's/(.*)=.*/\1/' | xargs); }

function set-env { load-env ${SERVER_HOME}/env/secrets.env; load-env ${SERVER_HOME}/env/services.env; }
function unset-env { unload-env ${SERVER_HOME}/env/services.env; unload-env ${SERVER_HOME}/env/secrets.env; }

function set-services { load-env ${SERVER_HOME}/env/services.env; }
function unset-services { unload-env ${SERVER_HOME}/env/services.env; }

# ---------------------------------------------------------------------------- #
#               ------- Network ------
# ---------------------------------------------------------------------------- #

# IP addresses
function local-ip {
  local interface="${1:-enp6s0}"
  export LOCAL_IP=$(ip -4 -o addr show "$interface" | awk '{ print $4 }' | cut -d/ -f1 | head -n1)
}

function local-ipv4 {
  local interface="${1:-enp6s0}"
  LOCAL_IPV4=$(ip -4 -o addr show "$interface" | awk '{ print $4 }' | cut -d/ -f1 | head -n1)
  echo ${LOCAL_IPV4}
}

function local-ipv6 {
  local interface="${1:-enp6s0}"
  LOCAL_IPV6=$(ip -6 -o addr show "$interface" | awk '{ print $4 }' | cut -d/ -f1 | head -n1)
  echo ${LOCAL_IPV6}
}

# Alternative public IP URL: ifconfig.me
function public-ip {
  export PUBLIC_IP=$(curl -s ipinfo.io/ip)
  echo ${PUBLIC_IP}
}

# Full summary
function ii {
  RED='\e[31m'
  NC='\e[39m'
  echo -e "\nYou are logged on ${RED}$(hostname)"
  echo -e "\nAdditional information:$NC"
  uname -a
  echo -e "\n${RED}Users logged on:$NC"
  w -h
  echo -e "\n${RED}Current date:$NC"
  date
  echo -e "\n${RED}Machine stats:$NC"
  uptime
  echo -e "\n${RED}Memory stats:$NC"
  free
  local-ip 2>&-
  echo -e "\n${RED}Local IP Address:$NC"
  echo "${LOCAL_IP:-"Not connected"}"
  public-ip 2>&-
  echo -e "\n${RED}Public IP Address:$NC"
  echo "${PUBLIC_IP:-"Not connected"}"
  echo
}

# ---------------------------------------------------------------------------- #
#               ------- ntfy ------
# ---------------------------------------------------------------------------- #
ntfy-done-fn() {
  doppler run --command='ntfy publish -u ${NTFY_ADMIN_USER}:${NTFY_ADMIN_PASSWORD} --wait-cmd ${NTFY_HOST}/home_server "Done!" -- $@'
}

# ---------------------------------------------------------------------------- #
#               ------- Terraform ------
# ---------------------------------------------------------------------------- #
function terraform-fn { terraform "$@"; }
function terraform-state-fn { terraform state "$@"; }
