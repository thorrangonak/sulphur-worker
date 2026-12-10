FROM runpod/worker-comfyui:5.10.0-base-cuda12.8.1

# GGUF node'unu dogrudan git'ten kur (registry adi guvenilmez cikti)
RUN git clone --depth 1 https://github.com/city96/ComfyUI-GGUF.git /comfyui/custom_nodes/ComfyUI-GGUF \
    && pip install --no-cache-dir -r /comfyui/custom_nodes/ComfyUI-GGUF/requirements.txt \
    && pip install --no-cache-dir gguf sentencepiece \
    && ls /comfyui/custom_nodes/ComfyUI-GGUF/__init__.py
