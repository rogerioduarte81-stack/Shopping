# Produto 360° (vídeo 10s)

Este repositório contém um script simples para gerar um vídeo de 10 segundos com o produto girando 360° sobre fundo branco, a partir de uma imagem estática.

## Requisitos

- `ffmpeg` instalado no sistema.

## Como gerar o vídeo

1. Coloque a imagem do produto na raiz do repositório (ex.: `produto.jpg`).
2. Execute o script:

```bash
./scripts/make_rotation_video.sh produto.jpg produto-360.mp4
```

O arquivo `produto-360.mp4` será criado com 10 segundos e 30 fps, girando 360° em fundo branco.
