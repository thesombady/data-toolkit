#!/usr/bin/env bash
set -euo pipefail

states=2
ecoll=$(colselect 1 sing.tab)

sumColumns() {
  local file="${*: -1}"
  local factor=("${@: -2:1}")
  local specs=("${@:1:$#-2}")
  colselect "${specs[@]}" "$file"  \
    | transpose                    \
    | reduce sum                   \
    | transpose | map "X*${factor[*]}"              
}

sing=$(sumColumns 3-4 0.25 sing.tab)
psing=$(sumColumns 2 5-6 0.25 sing.tab)

trip=$(sumColumns 3-4 0.75 trip.tab)
ptrip=$(sumColumns 2 5-6 0.75 trip.tab)

trans=$(coljoin <(cat <<< "$sing") <(cat <<< "$trip") | transpose | reduce sum | transpose)
ptrans=$(coljoin <(cat <<< "$psing") <(cat <<< "$ptrip"))

cs=$(transpose                   \
    <(paste                      \
      <(printf '%s\n' "$ptrans") \
      <(printf '%s\n' "$trans")) \
    | reduce sum                 \
    | transpose                  \
)

# pcoll=$(colmath '$1 / $2'      \
#   coljoin "$ptrans" "$cs"   \
# )
  # <(paste                      \
  #   <(printf '%s\n' "$ptrans") \
  #   <(printf '%s\n' "$cs")     \
  # )                            \
# )

# printf "%s\n" "$trans"
# coljoin <(cat <<< "$ecoll") <(cat <<< "$cs") | gplot --logx
# printf "%s\n" "$cs" | gplot
