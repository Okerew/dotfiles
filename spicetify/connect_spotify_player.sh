DEVICE_ID=$(
  spotify_player get key devices |
    jq -r --arg hostname "$(scutil --get ComputerName)" \
      '.[] | select(.name == $hostname) | .id' |
    head -n 1
)

if [[ -n "$DEVICE_ID" ]]; then
  spotify_player connect --id "$DEVICE_ID"
else
  echo "No matching Spotify device found."
fi
