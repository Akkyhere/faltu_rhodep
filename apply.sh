#!/usr/bin/env bash
# Har repo sync ke baad ROM folder se chalao: bash <path>/faltu_rhodep/apply.sh
H=$(cd "$(dirname "$0")" && pwd); [ -d .repo ] || { echo "RUKO: ROM folder se chalao"; exit 1; }
ok=0; n=0
while read -r f; do
  n=$((n+1)); p=$(dirname "${f#"$H/patches/"}"); s=$(git mailinfo /dev/null /dev/null < "$f" | sed -n 's/^Subject: //p')
  if [ "$(git -C "$p" log -1 --format=%s)" = "$s" ]; then echo "PEHLE SE  $p"; ok=$((ok+1))
  elif git -C "$p" am -q --no-gpg-sign "$f"; then echo "LAGA      $p"; ok=$((ok+1))
  else git -C "$p" am --abort; echo "FAIL      $p"; fi
done < <(find "$H/patches" -name '*.patch' | sort)
echo "PATCHES: $ok/$n"; [ "$ok" = "$n" ]
