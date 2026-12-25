# GrowSide - American City Game

## 🎮 Visão Geral

**GrowSide** é um jogo de cidade estilo americano para Android, desenvolvido em Godot 4.4. O jogo apresenta:

- **155 models 3D** americanos (casas, comércios, veículos, natureza)
- **137 cenas urbanas** detalhadas e validadas
- **78 materials PBR** com texturas americanas
- **8 shaders visuais** (neon, pulsação, rua molhada, contornos)
- **4 scripts de animação** (neon, lâmpadas, props, portas)
- **Estilo 100% americano** (sem elementos brasileiros)

## 📂 Estrutura do Repositório

```
growside/
├── scenes/           # 137 cenas .tscn (urbanas, interiores, props)
├── Models/           # 231 models .glb (americanos + sistema anterior)
├── Materials/        # 117 materials .tres (PBR)
├── Shaders/          # 8 shaders .gdshader (visuais)
├── Scripts/          # 4 scripts .gd (animação)
├── american/         # Estilo americano (casas, trailers, comércios)
├── urban_details/    # Props de rua americanos
├── commerce/         # Comércios (post office, bank, supermarket, etc.)
├── veiculos/         # Veículos (pickup, van, conversível, harley)
├── sinalizacao/      # Sinalização (stop sign, speed limit, parking)
├── arvore/           # Árvores americanas (outono, outono_avancado)
├── calcada/          # Calçadas (calcada, calcada_intertravada)
├── .gitignore        # Configurado Godot 4+ (exclui builds/APK)
├── LICENSE           # Licença de direitos autorais
├── README.md         # Esta arquivo
├── HANDOFF_GROWSIDE.md # Guia de handoff
├── COMO_JOGAR.txt    # Instruções de jogo
├── export_presets.cfg # Configurações exportação Android
└── project.godot     # Configuração Godot 4
```

## 🚀 Como Executar / Exportar

### Pré-requisitos

- Godot 4.4 instalado (o CI usa 4.4.1)
- Android SDK e Build Tools configurados (para export Android)
- Pelo menos 2GB de espaço livre

### Exportar para Android

```bash
# No Godot Editor:
1. Project → Export → Android
2. Clique em "Add" para configurar plataforma
3. Configure template e flags
4. Clique em "Export" para gerar builds/growside-debug.apk
```

### Controles

- **Movimento**: Setas direcionais ou WASD
- **Pular**: Espaço
- **Interagir**: C ou botão A do gamepad
- **Menu**: M ou botão Start

## 🧪 Estado dos testes e do build

- Suíte de contratos: `tests/test_growside_contracts.py` — 16.784 testes estáticos.
  Eles leem o texto dos scripts; não abrem a Godot.
- Rodar: `python3 tools/run_test_chunks.py` (lotes de 150 classes). A suíte inteira
  de uma vez estoura tempo/memória no sandbox sem engine.
- Estado em 25/12/2026: 0 falhas, 2 skips (contratos do PR #2).
- Limitação: o sandbox não tem Godot nem Blender. Compilar, abrir cenas e testar
  o jogo no Android só é possível no editor ou no CI.
- APK debug: workflow `.github/workflows/apk-debug.yml`, que publica o artifact
  `growside-debug-apk`.
- Registro da varredura: `docs/TESTES_BASELINE.md`.

## 📜 Licença

Este projeto está licenciado sob os termos da licença MIT. Veja o arquivo LICENSE para mais detalhes.

⚠️ **IMPORTANTE**: Este jogo está protegido por direitos autorais. Não é permitido reproduzir, distribuir ou modificar este jogo sem permissão escrita do desenvolvedor.

## 🛠️ Tecnologias

- **Motor**: Godot 4.4
- **Linguagem**: GDScript 2.0
- **Modelos**: Meshs primitivos Godot (BoxMesh, CylinderMesh, SphereMesh)
- **Shaders**: Godot Shading Language (GDScript shader)
- **Texturas**: PBR materials (.tres)

## 📞 Contato

Desenvolvedor: [Seu Nome/Username]
Repositório: https://github.com/REALMLIFE-design/growside
