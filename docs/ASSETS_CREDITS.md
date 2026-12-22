# Créditos de assets externos

Todos os assets abaixo vêm do [Poly Haven](https://polyhaven.com) e são licenciados
como **CC0 (domínio público)** — uso comercial permitido, sem atribuição obrigatória.
Licença: https://polyhaven.com/license

Os arquivos foram baixados via API oficial e o script `tools/download_polyhaven_assets.py`
pode ser usado para baixá-los novamente.

## Modelos (Models/polyhaven/)

| Arquivo | Asset | URL |
| --- | --- | --- |
| `street_lamp_01` | Street Lamp 01 | https://polyhaven.com/a/street_lamp_01 |
| `concrete_road_barrier` | Concrete Road Barrier | https://polyhaven.com/a/concrete_road_barrier |
| `metal_trash_can` | Metal Trash Can | https://polyhaven.com/a/metal_trash_can |
| `wooden_crate_01` | Wooden Crate 01 | https://polyhaven.com/a/wooden_crate_01 |
| `cardboard_box_01` | Cardboard Box 01 | https://polyhaven.com/a/cardboard_box_01 |
| `painted_wooden_bench` | Painted Wooden Bench | https://polyhaven.com/a/painted_wooden_bench |

Formato: glTF 2.0 com texturas 1k (diffuse, normal GL, ARM).

## Texturas (Textures/*_1k.jpg)

| Asset | URL |
| --- | --- |
| `asphalt_02` | https://polyhaven.com/a/asphalt_02 |
| `chipped_concrete` | https://polyhaven.com/a/chipped_concrete |
| `painted_brick` | https://polyhaven.com/a/painted_brick |
| `clay_roof_tiles` | https://polyhaven.com/a/clay_roof_tiles |
| `dirt` | https://polyhaven.com/a/dirt |

Mapa de cada textura: `_diff_1k.jpg` (albedo), `_nor_gl_1k.jpg` (normal OpenGL),
`_rough_1k.jpg` (roughness).

## Observações para o Godot

- Ao abrir o projeto no editor, o Godot gera automaticamente os `.import` dos
  arquivos novos (`.gltf`, `.jpg`).
- Os models glTF mantêm a estrutura de pastas original para que as referências
  de `.bin` e texturas funcionem.
