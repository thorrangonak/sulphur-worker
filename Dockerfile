FROM runpod/worker-comfyui:5.10.0-base-cuda12.8.1

# GGUF node (Sulphur-3 Turbo)
RUN git clone --depth 1 https://github.com/city96/ComfyUI-GGUF.git /comfyui/custom_nodes/ComfyUI-GGUF \
    && pip install --no-cache-dir -r /comfyui/custom_nodes/ComfyUI-GGUF/requirements.txt \
    && pip install --no-cache-dir gguf sentencepiece \
    && ls /comfyui/custom_nodes/ComfyUI-GGUF/__init__.py

# Lightricks ComfyUI-LTXVideo (IC-LoRA: Alpha-Gen vb.)
RUN git clone --depth 1 https://github.com/Lightricks/ComfyUI-LTXVideo.git /comfyui/custom_nodes/ComfyUI-LTXVideo \
    && pip install --no-cache-dir -r /comfyui/custom_nodes/ComfyUI-LTXVideo/requirements.txt \
    && ls /comfyui/custom_nodes/ComfyUI-LTXVideo/iclora.py

# Network volume ek klasor eslemeleri (LTX latent upscaler + text_encoders/diffusion_models alias)
RUN printf '\nwetro_extra:\n  base_path: /runpod-volume\n  latent_upscale_models: models/latent_upscale_models/\n  text_encoders: models/clip/\n  diffusion_models: models/unet/\n  audio_encoders: models/audio_encoders/\n  model_patches: models/model_patches/\n' >> /comfyui/extra_model_paths.yaml \
    && cat /comfyui/extra_model_paths.yaml
