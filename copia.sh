#!/usr/bin/env bash
# Copia le immagini di immagini.txt nel registro dell'organizzazione e aggiorna immagini.json.
# Uso: ORG=nome-organizzazione ./copia.sh      (serve skopeo, con accesso già fatto a ghcr.io)
# Ogni copia ha la data nel nome e non viene mai sovrascritta: le precedenti restano disponibili.
set -uo pipefail
: "${ORG:?indicare l organizzazione}"
ORG=$(printf '%s' "$ORG" | tr '[:upper:]' '[:lower:]')
OGGI=${OGGI:-$(date -u +%Y%m%d)}
JSON=immagini.json
[ -s "$JSON" ] || echo '{"formato":1,"immagini":{}}' > "$JSON"
errori=0
while IFS='|' read -r origine nome _; do
  origine=$(echo "$origine" | xargs); nome=$(echo "$nome" | xargs)
  case "$origine" in ''|\#*) continue;; esac
  # Docker Hub accetta i nomi brevi, skopeo vuole anche ":latest".
  completa=$origine
  case "${origine##*/}" in *:*) ;; *) completa="$origine:latest";; esac
  versione=${completa##*:}
  if ! impronta=$(skopeo inspect --raw "docker://$completa" | sha256sum | cut -d' ' -f1) || [ -z "$impronta" ]; then
    echo "::error::$origine non è più disponibile all'origine (la copia già fatta resta valida)"; errori=1; continue
  fi
  copia="ghcr.io/$ORG/$nome"
  if [ "$(jq -r --arg o "$origine" '.immagini[$o].copia // ""' "$JSON")" = "$copia@sha256:$impronta" ]; then
    echo "invariata  $origine"; continue
  fi
  # --all: tutte le architetture (Intel e Apple Silicon); --preserve-digests: copia identica.
  if skopeo copy --all --preserve-digests --retry-times 3 "docker://$completa" "docker://$copia:$versione-$OGGI"; then
    jq --arg o "$origine" --arg c "$copia@sha256:$impronta" --arg t "$versione-$OGGI" \
      '.immagini[$o] = {copia: $c, versione: $t}' "$JSON" > "$JSON.nuovo" && mv "$JSON.nuovo" "$JSON"
    echo "copiata    $origine -> $copia:$versione-$OGGI"
  else
    echo "::error::copia di $origine non riuscita"; errori=1
  fi
done < immagini.txt
exit $errori
