#!/usr/bin/env bash
# Controlla, senza scaricarle, se le immagini usate da NetSketch esistono ancora e se ci sono per ARM64 (Mac M1).
# Uso, dalla cartella registro-progetto:  ./verifica.sh        (serve Docker avviato)
cd "$(dirname "$0")" || exit 1
command -v docker >/dev/null || { echo "Docker non trovato: installa prima un motore (PIANO-CONTAINER.md, punto 3)."; exit 1; }
printf '%-46s %-16s %s\n' IMMAGINE DISPONIBILE ARM64
{ sed -E 's/^# da verificare: //' immagini.txt | grep -v '^#' | cut -d'|' -f1
  printf '%s\n' kasmweb/core-kali-rolling:1.18.0 ghcr.io/nokia/srlinux; } | while read -r i; do
  [ -n "$i" ] || continue
  if m=$(docker manifest inspect -v "$i" </dev/null 2>/dev/null); then
    case "$m" in *'"architecture": "arm64"'*) a=si;; *) a=no;; esac
    printf '%-46s %-16s %s\n' "$i" si "$a"
  else
    printf '%-46s %-16s %s\n' "$i" "NO (o rete)" -
  fi
done
