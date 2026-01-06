#!/bin/bash

INPUT="/home/aner/code/ai/piper/piper-voices/sentences.csv"
AUDIO_DIR="$HOME/code/ai/piper/piper-voices/audio/"
VOICE_MODEL="$HOME/code/ai/piper/piper-models/en_US-amy-medium.onnx"

mkdir -p "$AUDIO_DIR"

{
  read header

  while IFS=',' read -r csv_id sentence; do
    # CORRECCIÓN: Comillas simples externas, dobles internas
    csv_id=$(echo "$csv_id" | tr -d ' ' | tr -d '"')
    sentence=$(echo "$sentence" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//' | sed 's/^"//;s/"$//')

    if [[ -z "$sentence" ]]; then
      echo "skipping empty line"
      continue
    fi

    # Generar nombre descriptivo
    keywords=$(echo "$sentence" | awk '{print $3 " " $4 " " $5}' | tr ' ' '_' | tr -d '?' | tr -d "'")
    id="${csv_id}_${keywords}"

    echo "Generated audio: $id.mp3 - From: $sentence"

    if [[ ! -f "$AUDIO_DIR/${id}.mp3" ]]; then
      echo "generating audio for: $id"

      echo "$sentence" | piper \
        --model "$VOICE_MODEL" \
        --output_file "$AUDIO_DIR/${id}.wav"

      ffmpeg -i "$AUDIO_DIR/${id}.wav" \
        -codec:a libmp3lame \
        -qscale:a 2 \
        "$AUDIO_DIR/${id}.mp3" \
        -y -hide_banner -loglevel error

      rm "$AUDIO_DIR/${id}.wav"
      echo "Created: $AUDIO_DIR/${id}.mp3"
    else
      echo "Skipping existing: $id"
    fi

  done
} <"$INPUT"

echo "all created audios in: $AUDIO_DIR/"
