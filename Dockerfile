FROM runpod/worker-comfyui:5.10.0-base-cuda12.8.1

# GGUF destegi (Sulphur-3 Q4 icin) + MiniMax H3 gereksinimleri
RUN comfy-node-install comfyui-gguf
RUN pip install --no-cache-dir gguf sentencepiece
