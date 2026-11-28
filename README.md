# GTGTA Launcher (não oficial)

Launcher e ferramenta de diagnóstico para quem joga o projeto de fãs
[Grand Theft GTA](https://grandtheftgta.com/) no navegador e sofre com
travadas e congelamentos.

> **Aviso:** projeto de fãs, sem afiliação com a Rockstar Games, com a
> Take-Two nem com o criador do site. Este repositório **não contém nem
> hospeda nenhum arquivo do jogo**. Tudo é carregado direto do site original.

## O que faz

- **Diagnóstico:** detecta se o navegador usa GPU de verdade (ou renderização
  por CPU), mostra WebGL/WebGPU, escala do sistema, latência até o site,
  FPS e a maior travada do seu aparelho.
- **Modo embutido:** abre o jogo em um iframe com resolução interna
  escolhida (720p a 2K) e escala para a tela.
- **Janela separada:** alternativa caso o site não aceite ser embutido.
- **Atalhos de desktop:** abrem o jogo em janela de app, perfil limpo e
  flags de desempenho do Chrome/Edge.

## Como usar

1. **Online:** abra a página do GitHub Pages deste repositório.
2. **Local:** baixe o repositório e abra `index.html` no Chrome ou Edge.
   Se gamepad ou áudio falharem em `file://`, rode `python -m http.server 8000`
   e acesse `http://localhost:8000`.
3. **Atalho:** execute `launch-windows.bat` (Windows) ou `launch-unix.sh`
   (Linux/macOS, use `chmod +x launch-unix.sh`).

## Limitações (leia antes de abrir issue)

- O launcher **não deixa o jogo mais rápido** do que o código dele permite.
  Congelamentos por compilação de shaders, carregamento de assets ou servidor
  lotado só o criador do site pode corrigir.
- Resolução alta pesa mais na GPU. Se travar em 2K, teste 1080p ou 720p.
- Se o site bloquear iframes (`X-Frame-Options` / `frame-ancestors`), o modo
  embutido fica em branco. Use "Abrir em janela" ou os atalhos.
- `--use-angle=vulkan` no `.bat` é experimental e pode causar instabilidade.

## Dicas rápidas

- Ative a aceleração de hardware no navegador.
- Em notebooks, force o navegador para a GPU dedicada em
  Configurações do Windows > Sistema > Tela > Gráficos.
- Se o Windows usa escala de 125% ou 150%, o `.bat` já força
  `--force-device-scale-factor=1` para evitar renderizar pixels demais.
- Reporte travadas ao criador (@bakdotdev no X) com os dados do diagnóstico.

## Licença

MIT. Vale apenas para o código deste launcher, não para o jogo.
