# Getting Started with GrowSide

## 🎯 Primeiros Passos

### 1. Clonar o Repositório

```bash
git clone https://github.com/REALMLIFE-design/growside.git
cd growside
```

### 2. Abrir no Godot Editor

```bash
godot editor/
# ou arraste o projeto para a janela do Godot
```

### 3. Primeira Execução

#### No Editor:
1. Clique em "Run" (▶️) para abrir a cena principal
2. Use controles: WASD/setas + espaço + M

#### No Android:
1. `Project → Export → Android`
2. Conecte seu dispositivo via USB
3. Ou build o APK e transfira manualmente

### 4. Estrutura de Pastas Importante

```
Pastas fonte (versionadas no Git):
├── scenes/     # Arquivos .tscn - NÃO modifique diretamente no editor sem commit
├── Models/     # Models .glb - use como referência ou importe novamente
├── Materials/  # Materials .tres - conecte aos models
├── Shaders/    # Shaders .gdshader - assign nos materials
├── Scripts/    # Scripts .gd - attach nos nodes

Pastas NÃO versionadas (excluídas pelo .gitignore):
├── builds/     # APKs exportados - gere no Godot Editor
├── temp/       # Temporários do Godot
└── .godot/     # Configuração do editor local
```

### 5. Adicionando Novos Assets Americanos

#### Formato Padrão (já validado):

1. **Modelo**: Use meshes primitivos Godot (BoxMesh, CylinderMesh, SphereMesh)
2. **Material**: Crie .tres com shader PBR
3. **Shader**: Use padrões do projeto (detail_noise, fresnel_rim, etc.)
4. **Script**: Anexe scripts .gd para animação se necessário
5. **Teste**: Valide cenas antes de commit

#### Exemplo Rápido - Nova Casa Americana:

```gdscript
# Script exemplo - prop_rotation.gd
extends Node3D

@export var speed = 20.0

func _process(delta):
    rotate(Vector3(0, 1, 0), speed * delta)
```

### 6. Convenções do Projeto

- **Estilo**: 100% americano (sem elementos brasileiros)
- **Meshes**: Apenas primitivos Godot (sem GLB externos inválidos)
- **Compatibilidade**: Deve funcionar com sistemas de calor, respect, recompensas
- **Performance**: Otimizado para mobile (alvos ~60 FPS)

### 7. Comandos Úteis

```bash
# Ver status do git
git status

# Ver log recente
git log --oneline -5

# Adicionar arquivos
git add .gitignore LICENSE README.md CONTRIBUTING.md

# Commit profissional
git commit -m "Descrição clara do que mudou"

# Push para GitHub
git push origin main
```
