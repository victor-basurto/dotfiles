# $HOME/.config/.dotfiles/zsh/functions/utils.zsh

# Function to display a directory tree using 'eza' with a customizable depth.
#
# Usage:
#   ltree           # Displays tree with default level 3
#   ltree <level>   # Displays tree up to <level> depth
#   ltree <level> <path> # Displays tree of <path> up to <level> depth
#   ltree <level> -L # Displays tree at <level> and passes -L to eza
#
# Arguments:
#   $1: Optional. The desired tree level (a positive integer). Defaults to 3.
#   $@: Any additional arguments are passed directly to 'eza'.
#
# Requires 'eza' to be installed.
ltree() {
  local level_arg=3 # Default level if no argument is provided
  local path_arg="" # Initialize path argument

  # Check if the first argument is a number (for the level)
  if [[ -n "$1" && "$1" =~ ^[0-9]+$ ]]; then
    level_arg="$1"
    shift # Remove the level argument from the list of arguments
  fi

  # All remaining arguments are passed to eza.
  # This allows for additional eza flags or a specific path.
  eza --tree --level="$level_arg" --icons --color --git --git-ignore --group-directories-first "$@"
  # eza -l --tree --level="$level_arg" --group-directories-first --icons=always --color=always --all --git-ignore --no-permissions --no-time --no-user --no-filesize --git "$@"
}


# Function to backup Obsidian vault
# Creates timestamped backups and maintains last 8 backups
#
# Usage:
#   bko
#
# Requires OBSIDIAN_VAULT environment variable or uses default path
bko() {
  # Source the backup logic
  source "$HOME/.config/zsh/functions/bko.zsh"
}
# Create a new AI prompt file from template
gprompt() {
  local TEMPLATE_PATH="$HOME/.config/.dotfiles/prompt-generator/templates/work-prompt.md"
  local TARGET_FILE="${1:-task.md}"

  if [ -f "$TEMPLATE_PATH" ]; then
    # Create file with date, then append template content
    echo "# Date: $(date +%Y-%m-%d)\n" > "$TARGET_FILE"
    cat "$TEMPLATE_PATH" >> "$TARGET_FILE"

    echo "✅ Created $TARGET_FILE from template."
    nvim "$TARGET_FILE"
  else
    echo "❌ Error: Template not found at $TEMPLATE_PATH"
  fi
}

# AEROSPACE
# list active windows with id and name
aero-active() {
  aerospace list-windows --all \
    | awk '{printf "%s  [%s]  %s\n", $1, $2, substr($0, index($0,$3))}' \
    | fzf --with-nth=2.. \
          --bind 'enter:execute(bash -c "aerospace focus --window-id {1}")+abort'
}
#--------------------------------
# fzf utils
#--------------------------------
# search files
ff() {
  local file
  file=$(fd . --type f | fzf \
    --preview 'bat --color=always --style=numbers {}')
  [[ -n $file ]] && nvim "$file"
}
# search words in files
fw() {
  local result
  result=$(rg --line-number --no-heading --color=always . | fzf \
    --ansi \
    --preview 'bat --color=always --style=numbers --highlight-line {2} {1}' \
    --delimiter ':' \
    --nth 3.. \
    --bind 'enter:execute(nvim +{2} {1})')
}
# YAZI
# start yazi navigation
y() {
  local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
  yazi "$@" --cwd-file="$tmp"
  IFS= read -r -d '' cwd < "$tmp"
  [ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && builtin cd -- "$cwd"
  rm -f -- "$tmp"
}

#--------------------------------------------------
# TUXEDO utils
# Open tuxedo inside GoogleDrive/work-todo/
#---------------------------------------------------
tx() {
  tuxedo "$TODO_DIR/$1"
}

#--------------------------------------------------
# MKDIR utils
#---------------------------------------------------
# mkdir and cd into it.
mkcd() {
  mkdir -p "$1" && cd "$1"
}

# switch up several parent directories
up() {
  local d=""
  for ((i=1;i<=$1;i++)); do
    d+="../"
  done
  cd "$d"
}

# find file quickly
ffile() {
  find . -type f -iname "*$1*"
}

# find directory
fdir() {
  find . -type d -iname "*$1*"
}

# reload PROFILE
reload() {
  source ~/.zshrc
}

#--------------------------------------------------
# NPM Quick Commands
#--------------------------------------------------
# npm run build shortcut
rbuild() {
  npm run build
}

# npm run dev shortcut
rdev() {
  npm run dev
}

# build and run
build_run() {
  npm run build && npm run dev
}

#--------------------------------------------------
# SERIALIZATION - XMCloud Sitecore
#---------------------------------------------------
# xmcloud login
serlogin() {
  dotnet sitecore cloud login
}
# pull dev
serdev() {
  dotnet sitecore ser pull -n dev
}
# fix serialization command
serfix() {
  dotnet sitecore ser validate --fix
}

# Lists sxa-contentSettings paths and scopes across SCS .module.json files.
# Usage: scs-get-sxa-settings [search_dir]
#        scs-get-sxa-settings
#        scs-get-sxa-settings src/Project
scs-get-sxa-settings() {
  local dir="${1:-src/serialization}"
  find "$dir" -name "*.module.json" -exec jq -r '
    .items.includes[]?
    | select(.name == "sxa-contentSettings")
    | "\(input_filename): \(.path) -> \(.scope)"
  ' {} +
}
# Sets the scope of sxa-contentSettings rules in SCS .module.json files.
# Usage: scs-set-sxa-settings-scope [search_dir] [target_scope]
#        scs-get-sxa-settings-scope
#        scs-get-sxa-settings-scope src/serialization ItemAndChildren
scs-set-sxa-settings-scope() {
  local dir="${1:-src/serialization}"
  local scope="${2:-ItemAndDescendants}"

  find "$dir" -name "*.module.json" -exec sh -c '
    scope="$1"; shift
    for file do
      if jq -e ".items.includes[]? | select(.name == \"sxa-contentSettings\" and .scope != \"$scope\")" "$file" >/dev/null; then
        jq "(.items.includes[] | select(.name == \"sxa-contentSettings\")).scope = \"$scope\"" "$file" > "$file.tmp" && mv "$file.tmp" "$file"
        echo "Updated: $file"
      fi
    done
  ' sh "$scope" {} +
}
# ==============================================================================
# Function: ser_module
# Description: Pulls Sitecore serialization modules (Content or Media) for 
#              specific XM Cloud tenant sites using the Sitecore CLI.
# Usage:       ser_module <site> [--media|-m] [--help|-h]
# Options:     --media, -m   Pull the Media module instead of Content module
#              --help, -h    Display this help message
# Sites:       livealamar, brds, centralpark, deeringpark, livingston, 
#              seton, waterset
# Examples:    ser_module livealamar
#              ser_module livealamar --media
# ==============================================================================
ser_module() {
  local site=""
  local type="Content"

  # loop through all passed arguments to process flags and target site
  for arg in "$@"; do
    case "$arg" in 
      --help|-h)
        # Show usage information and list of supported sites
        echo "Usage: ser_module <site> [--media|-m]"
        echo ""
        echo "Pulls serialized Sitecore items for the specified site."
        echo ""
        echo "Options:"
        echo "  --media, -m   Pull '-Media' module instead of default '-Content' module"
        echo "  --help, -h    Show this help message"
        echo ""
        echo "Valid sites:"
        echo "  livealamar, brds, centralpark, deeringpark, livingston, seton, waterset"
        return 0
        ;;
      --media|-m)
        # switch target module suffix from content to media
        type="Media"
        ;;
      *)
        # assign the first non-flag argument as the site name (converted to lowercase)
        if [[ -z "$site" ]]; then
          site=$(echo "$arg" | tr '[:upper:]' '[:lower:]')
        fi
        ;;
    esac
  done

  # execute the pull command based on the selected site and type
  case "$site" in
    "livealamar")
      dotnet sitecore ser pull -n dev -i "LiveAtAlamar-HeadlessSxaWebsite-$type"
      ;;

    "brds")
      dotnet sitecore ser pull -n dev -i "BrdsLand-HeadlessSxaWebsite-$type"
      ;;

    "briarchapel")
      dotnet sitecore ser pull -n dev -i "BriarChapel-HeadlessSxaWebsite-$type"
      ;;
      
    "centralpark")
      dotnet sitecore ser pull -n dev -i "CentralPark-HeadlessSxaWebsite-$type"
      ;;

    "deeringpark")
      dotnet sitecore ser pull -n dev -i "DeeringPark-HeadlessSxaWebsite-$type"
      ;;

    "elyson")
      dotnet sitecore ser pull -n dev -i "Elyson-HeadlessSxaWebsite-$type"
      ;;

    "gardenlight")
      dotnet sitecore ser pull -n dev -i "GardenLightCityPlace-HeadlessSxaWebsite-$type"
      ;;

    "lakepointe")
      dotnet sitecore ser pull -n dev -i "Lakepointe-HeadlessSxaWebsite-$type"
      ;;

    "livealamar")
      dotnet sitecore ser pull -n dev -i "LiveAtAlamar-HeadlessSxaWebsite-$type"
      ;;

    "livingston")
      dotnet sitecore ser pull -n dev -i "Livingston-HeadlessSxaWebsite-$type"
      ;;

    "rockland")
      dotnet sitecore ser pull -n dev -i "Rocklandpark-HeadlessSxaWebsite-$type"
      ;;

    "setonridge")
      dotnet sitecore ser pull -n dev -i "SetonRidge-HeadlessSxaWebsite-$type"
      ;;

    "seton")
      dotnet sitecore ser pull -n dev -i "Seton-HeadlessSxaWebsite-$type"
      ;;

    "orchards")
      dotnet sitecore ser pull -n dev -i "TheOrchards-HeadlessSxaWebsite-$type"
      ;;

    "waterset")
      dotnet sitecore ser pull -n dev -i "WatersetMobilityFees-HeadlessSxaWebsite-$type"
      ;;
    "")
      # error when no site parameter is provided
      echo "Error: No site provided."
      echo "Usage: ser_module <site> [--media|-m]"
      echo "Run 'ser_module --help' for details."
      return 1
      ;;
    *)
      # error when the provided site doesn't match any known options
      echo "Error: Unknown site '$site'"
      echo "Valid options: briarchapel, elyson, gardenlight, livealamar, lakepointe, brds, centralpark, deeringpark, livingston, seton, waterset"
      return 1
      ;;
  esac
}
# ==============================================================================
# Tailwind Fuzzy Search
# Description: Search for specific tailwindcss class or names or words
# Usage:       twgrep "className"
#              twgrep "hover:"
#              twgrep "dark:"
# ==============================================================================
twgrep() {
  rg -n \
    --hidden \
    -g '*.{ts,tsx,js,jsx,css}' \
    -g '!node_modules/**' \
    -g '!**/.next/**' \
    -g '!**/.turbo/**' \
    "$@"
}
