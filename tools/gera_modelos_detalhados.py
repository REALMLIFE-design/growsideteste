#!/usr/bin/env python3
"""Gera os modelos quebrados do projeto com geometria detalhada, UVs, texturas
procedurais e materiais ShaderMaterial (shaders/model_surface.gdshader).

Uso: python3 tools/gera_modelos_detalhados.py
"""
import glob
import json
import os
import re
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from modelos_detalhados import (ROOT, MODELS, MATDIR, Mesh, gerar_texturas,
                               export_glb, escrever_material)
import gen_casas_catalogo
import gen_especiais
import gen_utilidades
import gen_rua
import gen_rua2
import gen_veiculos
import gen_roupas
from gen_rua import arvore_detalhada, stop_sign, placa_limite, placa_alta, no_parking, parking_sign
from gen_rua import direction_sign, rua_sign, semaforo, faixa, painel_info
from gen_rua2 import (calcada, cerca, park_bench, lixeira, lixeira_pequena, mailbox,
                      lamp_post_full, neon_sign, steel_grille, fire_escape, enxada,
                      regador, saco_adubo, semente_pacifica)
from gen_utilidades import (caixa_eletronico, guiche_atendimento, carrinho_hotdog,
                            fonte_publica, canteiro_flores, grama, telefone_publico)
from gen_especiais import (trailer_detalhado, banco_classico, posto_gasolina,
                           predio_abandonado, banheiro_publico)
from gen_casas import loja_detalhada
from gen_veiculos import pickup, van, conversivel, carro_antigo, harley, carrinho_antigo

MODELOS = {}
for mod in (gen_casas_catalogo, gen_especiais, gen_utilidades, gen_rua, gen_rua2,
            gen_veiculos, gen_roupas):
    MODELOS.update(mod.MODELOS)


def mk(nome, fn):
    def build():
        m = Mesh(nome)
        fn(m)
        return m
    return build


def reg(path, fn, tex='wall', tint=(1.0, 1.0, 1.0), rough=0.82, metal=0.05, **kw):
    MODELOS[path] = (fn, dict(texture=tex, tint=tint, roughness=rough, metallic=metal, **kw))


# ---- arvores
reg('arvore/fruitaria', mk('fruitaria', lambda m: arvore_detalhada(m, altura=2.2, copa=0.95, frutos=((0.85, 0.22, 0.18), (0.94, 0.6, 0.16)))), tex='foliage', rough=0.9)
reg('arvore/mini', mk('mini', lambda m: arvore_detalhada(m, altura=1.1, copa=0.5, tronco_r=0.08)), tex='foliage', rough=0.9)
reg('arvore/outono', mk('outono', lambda m: arvore_detalhada(m, altura=2.3, copa=1.05, folhas=((0.82, 0.38, 0.14), (0.9, 0.56, 0.16), (0.72, 0.26, 0.12)))), tex='foliage', rough=0.9)
reg('arvore/outono_avancado', mk('outono_avancado', lambda m: arvore_detalhada(m, altura=2.6, copa=1.2, folhas=((0.86, 0.3, 0.12), (0.94, 0.62, 0.16), (0.76, 0.2, 0.14), (0.9, 0.78, 0.24)))), tex='foliage', rough=0.9)
reg('arvore/sombra', mk('sombra', lambda m: arvore_detalhada(m, altura=2.6, copa=1.35, folhas=((0.14, 0.3, 0.18), (0.18, 0.36, 0.22), (0.12, 0.26, 0.16)), tronco_r=0.16)), tex='foliage', rough=0.9)
reg('arvore_media', mk('arvore_media', lambda m: arvore_detalhada(m, altura=2.2, copa=1.0)), tex='foliage', rough=0.9)
reg('arvore_pequena', mk('arvore_pequena', lambda m: arvore_detalhada(m, altura=1.5, copa=0.65, tronco_r=0.09)), tex='foliage', rough=0.9)
reg('palmeira', mk('palmeira', lambda m: arvore_detalhada(m, genero='palmeira')), tex='foliage', rough=0.9)

# ---- placas
reg('sinalizacao/stop_sign', mk('stop_sign', stop_sign), tex='fabric', rough=0.5, metal=0.2)
reg('sinalizacao/speed_limit', mk('speed_limit', lambda m: placa_limite(m, big=False)), tex='fabric', rough=0.5, metal=0.2)
reg('sinalizacao/placa_velocidade', mk('placa_velocidade', lambda m: placa_limite(m, big=False)), tex='fabric', rough=0.5, metal=0.2)
reg('sinalizacao/placa_alta', mk('placa_alta', placa_alta), tex='fabric', rough=0.5, metal=0.2)
reg('sinalizacao/no_parking', mk('no_parking', no_parking), tex='fabric', rough=0.5, metal=0.2)
reg('sinalizacao/parking_sign', mk('parking_sign', parking_sign), tex='fabric', rough=0.5, metal=0.2)
reg('sinalizacao/direction_sign', mk('direction_sign', direction_sign), tex='fabric', rough=0.5, metal=0.2)
reg('sinalizacao/rua_sign', mk('rua_sign', rua_sign), tex='fabric', rough=0.5, metal=0.2)
reg('sinalizacao/semaforo', mk('semaforo', semaforo), tex='metal', rough=0.5, metal=0.4)
reg('sinal_transito', mk('sinal_transito', semaforo), tex='metal', rough=0.5, metal=0.4)
reg('sinalizacao/faixa', mk('faixa', faixa), tex='asphalt', rough=0.9)
reg('painel_info', mk('painel_info', painel_info), tex='fabric', rough=0.7)

# ---- rua / calcadas / cercas / agricultura
reg('calcada', mk('calcada', calcada), tex='sidewalk', rough=0.9)
reg('calcada/calcada_intertravada', mk('calcada_intertravada', lambda m: calcada(m, intertravada=True)), tex='sidewalk', rough=0.9)
reg('cerca_branca', mk('cerca_branca', lambda m: cerca(m)), tex='wood', rough=0.8)
reg('cerca/cerca_extendida', mk('cerca_extendida', lambda m: cerca(m, comprimento=4.2, postes=3, portao=True)), tex='wood', rough=0.8)
reg('urban_details/park_bench', mk('park_bench', park_bench), tex='wood', rough=0.75)
reg('urban_details/trash_can_street', mk('trash_can_street', lixeira), tex='metal', rough=0.5, metal=0.45)
reg('lixo_publico', mk('lixo_publico', lambda m: lixeira(m, raio=0.3, altura=0.8, cor=(0.28, 0.32, 0.4))), tex='metal', rough=0.5, metal=0.45)
reg('lixo_pequeno', mk('lixo_pequeno', lixeira_pequena), tex='metal', rough=0.5, metal=0.45)
reg('urban_details/mailbox_glb', mk('mailbox_glb', mailbox), tex='metal', rough=0.5, metal=0.35)
reg('urban_details/lamp_post_full', mk('lamp_post_full', lamp_post_full), tex='metal', rough=0.45, metal=0.5)
reg('urban_details/neon_sign', mk('neon_sign', neon_sign), tex='neon', rough=0.4, metal=0.2, emission=0.9, emission_color=(1.0, 0.55, 0.9))
reg('urban_details/steel_grille', mk('steel_grille', steel_grille), tex='metal', rough=0.4, metal=0.6)
reg('urban_details/fire_escape', mk('fire_escape', fire_escape), tex='metal', rough=0.5, metal=0.55)
reg('agricultura/enxada_acesso', mk('enxada_acesso', lambda m: enxada(m, (0.62, 0.64, 0.68))), tex='wood', rough=0.7)
reg('agricultura/enxada_ouro', mk('enxada_ouro', lambda m: enxada(m, (0.9, 0.74, 0.3), (0.95, 0.82, 0.35))), tex='wood', rough=0.55, metal=0.4)
reg('agricultura/enxada_prata', mk('enxada_prata', lambda m: enxada(m, (0.82, 0.84, 0.88), (0.86, 0.9, 0.95))), tex='wood', rough=0.5, metal=0.5)
reg('agricultura/regador_grande', mk('regador_grande', regador), tex='metal', rough=0.45, metal=0.4)
reg('agricultura/adubo_organico', mk('adubo_organico', saco_adubo), tex='fabric', rough=0.9)
reg('agricultura/semente_pacifica', mk('semente_pacifica', semente_pacifica), tex='fabric', rough=0.85)

# ---- utilitarios
reg('bank_atm', mk('bank_atm', caixa_eletronico), tex='metal', rough=0.45, metal=0.4)
reg('guiche_atendimento', mk('guiche_atendimento', guiche_atendimento), tex='wood', rough=0.75)
reg('urban_details/hot_dog_vendor', mk('hot_dog_vendor', carrinho_hotdog), tex='metal', rough=0.5, metal=0.3)
reg('fonte_publica', mk('fonte_publica', fonte_publica), tex='concrete', rough=0.85)
reg('fonte_pequena', mk('fonte_pequena', lambda m: fonte_publica(m, pequena=True)), tex='concrete', rough=0.85)
reg('canteiro_flores', mk('canteiro_flores', canteiro_flores), tex='brick', rough=0.9)
reg('grama', mk('grama', grama), tex='foliage', rough=0.9)
reg('urban_details/phone_booth', mk('phone_booth', telefone_publico), tex='metal', rough=0.45, metal=0.4)

# ---- especiais
reg('american/trailer_double', mk('trailer_double', lambda m: trailer_detalhado(m, w=3.4, d=1.95, h=1.65, parede=(0.9, 0.9, 0.87), faixa=(0.28, 0.44, 0.62))), tex='metal', rough=0.55, metal=0.25)
reg('american/trailer_park', mk('trailer_park', lambda m: trailer_detalhado(m, w=2.7, d=1.8, h=1.45, parede=(0.86, 0.86, 0.84), teto=(0.64, 0.64, 0.62), faixa=(0.62, 0.42, 0.2), parque=True)), tex='metal', rough=0.55, metal=0.25)
reg('american/trailer_antigo', mk('trailer_antigo', lambda m: trailer_detalhado(m, w=2.5, d=1.75, h=1.4, parede=(0.82, 0.8, 0.74), teto=(0.6, 0.58, 0.54), faixa=(0.5, 0.34, 0.2), antigo=True)), tex='metal', rough=0.6, metal=0.2)
reg('american/trailer_luxo', mk('trailer_luxo', lambda m: trailer_detalhado(m, w=3.6, d=2.05, h=1.7, parede=(0.94, 0.93, 0.9), teto=(0.82, 0.82, 0.8), faixa=(0.72, 0.56, 0.2), luxo=True)), tex='metal', rough=0.45, metal=0.3)
reg('bank', mk('bank', banco_classico), tex='wall', rough=0.8)
reg('comercio/gas_station', mk('gas_station', posto_gasolina), tex='concrete', rough=0.7)
reg('posto_combustivel', mk('posto_combustivel', posto_gasolina), tex='concrete', rough=0.7)
reg('urban_details/abandoned_building', mk('abandoned_building', predio_abandonado), tex='brick', rough=0.92)
reg('banheiro_publico', mk('banheiro_publico', banheiro_publico), tex='wall', rough=0.85)

# ---- veiculos
reg('veiculos/pickup', mk('pickup', lambda m: pickup(m, cor=(0.7, 0.2, 0.16), nome='pickup')), tex='metal', rough=0.45, metal=0.35)
reg('veiculos/pickup_conversivel', mk('pickup_conversivel', lambda m: pickup(m, cor=(0.2, 0.42, 0.66), conversivel=True, nome='pickup_conversivel')), tex='metal', rough=0.45, metal=0.35)
reg('veiculos/conversivel', mk('conversivel', lambda m: conversivel(m, cor=(0.78, 0.2, 0.18))), tex='metal', rough=0.4, metal=0.4)
reg('veiculos/van', mk('van', lambda m: van(m, cor=(0.86, 0.86, 0.82))), tex='metal', rough=0.5, metal=0.3)
reg('veiculos/van_carga', mk('van_carga', lambda m: van(m, cor=(0.84, 0.82, 0.76), carga=True)), tex='metal', rough=0.55, metal=0.25)
reg('veiculos/harley', mk('harley', harley), tex='metal', rough=0.4, metal=0.55)
reg('veiculos/carro_antigo', mk('carro_antigo', carro_antigo), tex='metal', rough=0.4, metal=0.45)
reg('veiculos/carrinho_antigo', mk('carrinho_antigo', carrinho_antigo), tex='wood', rough=0.85)

# ---- casas em fileira
reg('american/building_terrace', mk('building_terrace', lambda m: loja_detalhada(m, w=2.7, d=2.3, h=1.65, parede=(0.78, 0.62, 0.48), letreiro_c=(0.78, 0.6, 0.25), toldo_a=(0.55, 0.25, 0.2), toldo_b=(0.92, 0.88, 0.8), toldo=False, andar_topo=True, parede_topo=(0.82, 0.74, 0.62))), tex='brick', rough=0.86)
reg('american/building_terrace2', mk('building_terrace2', lambda m: loja_detalhada(m, w=2.9, d=2.4, h=1.7, parede=(0.64, 0.56, 0.5), letreiro_c=(0.75, 0.55, 0.22), toldo_a=(0.25, 0.42, 0.32), toldo_b=(0.94, 0.9, 0.82), toldo=False, andar_topo=True, parede_topo=(0.7, 0.6, 0.52))), tex='brick', rough=0.86)


def main():
    texs = gerar_texturas()
    print('texturas:', len(texs))

    # 1) quebra total de glbs e cobertura
    faltando = []
    for f in sorted(glob.glob(os.path.join(MODELS, '**', '*.glb'), recursive=True)):
        rel = os.path.relpath(f, MODELS).replace(os.sep, '/')[:-4]
        b = open(f, 'rb').read()
        quebrado = b[:4] != b'glTF'
        if not quebrado:
            l = struct.unpack('<I', b[8:12])[0]
            quebrado = l != len(b)
        if quebrado and rel not in MODELOS and len(b) <= 1200:
            faltando.append(rel)
    if faltando:
        print('SEM CONSTRUTOR:', faltando)

    # 2) gera glbs dos modelos registrados
    gerados = 0
    for rel, (fn, spec) in sorted(MODELOS.items()):
        if fn is None:
            continue
        m = fn()
        export_glb(m, os.path.join(MODELS, rel + '.glb'))
        gerados += 1
    print('modelos gerados:', gerados)

    # 3) corrige cabecalho de glbs antigos validos (tamanho total == arquivo)
    hdr = 0
    for f in sorted(glob.glob(os.path.join(MODELS, '**', '*.glb'), recursive=True)):
        rel = os.path.relpath(f, MODELS).replace(os.sep, '/')[:-4]
        if rel in MODELOS:
            continue
        b = open(f, 'rb').read()
        if b[:4] == b'glTF':
            l = struct.unpack('<I', b[8:12])[0]
            if l != len(b) and l < 10_000_000:
                with open(f, 'r+b') as fh:
                    fh.seek(8)
                    fh.write(struct.pack('<I', len(b)))
                hdr += 1
    print('cabecalhos corrigidos:', hdr)

    # 4) materiais .tres para as cenas (Modelos gerados ou material ausente)
    mats = 0
    for cena in sorted(glob.glob(os.path.join(ROOT, 'scenes', '**', '*.tscn'), recursive=True)):
        s = open(cena, encoding='utf-8', errors='ignore').read()
        mm = re.search(r'path="res://(Models/[^"]+\.glb)"', s)
        mt = re.search(r'path="res://(Materials/[^"]+\.tres)"', s)
        if not mt:
            continue
        mat_rel = mt.group(1)[len('Materials/'):-5]
        mod_rel = mm.group(1)[len('Models/'):-4] if mm else None
        mat_path = os.path.join(MATDIR, mat_rel + '.tres')
        if mod_rel in MODELOS:
            fn, spec = MODELOS[mod_rel]
            escrever_material(mat_path, textura=spec.get('texture', 'wall'),
                              tint=spec.get('tint', (1, 1, 1)),
                              roughness=spec.get('roughness', 0.78),
                              metallic=spec.get('metallic', 0.08),
                              uv_scale=spec.get('uv_scale', 1.0),
                              detail=spec.get('detail', 0.2),
                              emission=spec.get('emission', 0.0),
                              emission_color=spec.get('emission_color', (1, 1, 1)))
            mats += 1
        elif not os.path.exists(mat_path):
            tex = 'fabric'
            if 'roupas' in mat_rel:
                tex = 'fabric'
            escrever_material(mat_path, textura=tex, tint=(1, 1, 1), roughness=0.8, metallic=0.0, detail=0.15)
            mats += 1
    print('materiais escritos:', mats)

    # 5) valida glbs gerados
    import validation
    validation.validar()


if __name__ == '__main__':
    main()
