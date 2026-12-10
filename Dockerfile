FROM runpod/worker-comfyui:5.11.0-base

# GGUF destegi (Sulphur-3 Q4 icin) + MiniMax H3 gereksinimleri
RUN comfy-node-install comfyui-gguf
RUN pip install --no-cache-dir gguf sentencepiece
