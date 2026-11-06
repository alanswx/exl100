#!/usr/bin/env bash
# ---------------------------------------------------------------------------
# Compila el core EXL 100 / Exeltel para todas las placas, cada una con su Quartus.
#
#   ./build_all.sh                 -> las cuatro placas
#   ./build_all.sh calypso sidi    -> solo las indicadas
#
# Rutas de Quartus: cambialas aqui o pasalas como variables de entorno
#   Q13=/ruta/quartus_sh Q17=... ./build_all.sh
# Los .rbf y los logs quedan en releases/
# ---------------------------------------------------------------------------
Q13="${Q13:-$HOME/altera/13.1/quartus/bin/quartus_sh}"
Q17="${Q17:-$HOME/intelFPGA_lite/17.0/quartus/bin/quartus_sh}"

ROOT="$(cd "$(dirname "$0")" && pwd)"
OUT="$ROOT/releases"
mkdir -p "$OUT"

BOARDS=("$@")
[ ${#BOARDS[@]} -eq 0 ] && BOARDS=(mist sidi poseidon calypso)

OK=""; FAIL=""
for B in "${BOARDS[@]}"; do
  # Cyclone III (MiST) solo esta hasta Quartus 13.1.
  # Cyclone 10 LP (Calypso) ya esta en 17.0.
  case "$B" in
    mist)          Q="$Q13" ;;
    sidi|poseidon|calypso) Q="$Q17" ;;
    *) echo "[$B] placa desconocida, me la salto"; FAIL="$FAIL $B"; continue ;;
  esac
  if [ ! -x "$Q" ]; then echo "[$B] no encuentro $Q"; FAIL="$FAIL $B"; continue; fi

  echo; echo "[$B] compilando con $Q ..."
  if ( cd "$ROOT/$B" && "$Q" --flow compile "exl100_$B" > "$OUT/exl100_$B.log" 2>&1 ) \
     && [ -f "$ROOT/$B/output_files/exl100_$B.rbf" ]; then
    cp -f "$ROOT/$B/output_files/exl100_$B.rbf" "$OUT/"
    echo "[$B] OK -> releases/exl100_$B.rbf"; OK="$OK $B"
  else
    echo "[$B] ERROR, ver releases/exl100_$B.log"; FAIL="$FAIL $B"
  fi
done

echo; echo "==========================================================="
[ -n "$OK" ]   && echo "Compiladas:$OK"
[ -n "$FAIL" ] && echo "CON ERRORES:$FAIL  (mira releases/exl100_<placa>.log)"
echo "==========================================================="
[ -z "$FAIL" ]
