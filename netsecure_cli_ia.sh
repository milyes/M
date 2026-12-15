#!/bin/bash
PROMPT="$1"
echo "[Z-CORE IA22] Scan en cours..."
mkdir -p logs

python3 << PY
from transformers import pipeline
import platform, shutil, subprocess, datetime, json

chat = pipeline("text-generation", model="distilgpt2")
data = {
  "date": datetime.datetime.now().strftime("%Y-%m-%d %H:%M:%S"),
  "os": platform.platform(),
  "disk": f"{shutil.disk_usage('/').free//(2**30)}GB libre"
}
res = chat("$PROMPT Données:" + json.dumps(data), max_length=300, do_sample=True, pad_token_id=50256)[0]["generated_text"]

with open("logs/rapport_$(date +%s).txt", "w") as f:
    f.write(res)
print(res)
print("\n✅ Rapport sauvé dans logs/")
PY

git add logs/ && git commit -m "Z-CORE: Rapport auto $(date)" && git push
