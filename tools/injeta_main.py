"""Injeta os modelos ocos do GROWSIDE na cidade do Main.tscn.

Substitui predios genericos pelos locais (virados pra rua mais proxima),
coloca props livres nas celulas de grama vagas e props "de frente" ao lado
do local que combinam com eles. So usa modelos cujo .glb existe (permite
rodar em branches parciais). Idempotente: cada no so entra uma vez.
Ids de ext_resource sao sequenciais e unicos: locais 900+, props 950+.
"""

import os

CAMINHO = 'scenes/Main.tscn'

LOCAIS = [
    'trailer_nino', 'adega', 'bar_sinuca', 'mercado_banca', 'ponto_onibus',
    'kitnet', 'casa_quebrada', 'cobertura', 'estufa', 'celeiro',
    'casarao_comendador', 'lava_jato', 'pedagio_damare', 'palco_baile',
    'banco_brisa', 'garagem_smokeway', 'mansao_dona_sol',
    'loja_marquise', 'predio_apartamentos', 'hotel', 'oficina_mecanica',
]

PROPS_LIVRES = ['cerca_cowboy', 'placa_smokeway', 'esquina_banca']
PROPS_PERTO = {
    'barril': ('lava_jato', 1.4, 0.0),
    'caixa_eletronico': ('banco_brisa', 1.4, -0.7),
    'carroca_dog': ('bar_sinuca', 1.4, 0.6),
    'banca_jornal': ('ponto_onibus', 1.4, 0.0),
    'lixeira': ('mercado_banca', 1.4, -0.5),
    'cone': ('pedagio_damare', 1.2, 0.5),
    'barricada_blitz': ('pedagio_damare', 1.2, -0.6),
    'monumento_fim': ('casarao_comendador', 1.6, 0.0),
    'canteiro_plantio': ('estufa', 1.4, 0.0),
    'orelhao': ('trailer_nino', 1.4, -0.5),
    'moto_entrega': ('oficina_mecanica', 1.4, 0.5),
}

BASE_ID = '10_pb578'


def le_cidade():
    txt = open(CAMINHO).read()
    blocks = txt.split('[node ')
    road, base, bld, bld_nodes, ocupadas, presentes = set(), set(), set(), [], set(), set()
    local_pos = {}
    DIRS = {(1.0, 0.0): '+z', (0.0, 1.0): '+x', (0.0, -1.0): '-x', (-1.0, 0.0): '-z'}
    for b in blocks[1:]:
        if not b.strip():
            continue
        lines = b.splitlines()
        hdr = lines[0]
        if 'parent="City Holder"' not in hdr:
            continue
        nome = hdr.split('name="')[1].split('"')[0]
        nl = nome.lower()
        tm = None
        for ln in lines:
            if ln.startswith('transform = Transform3D(') and ln.endswith(')'):
                tm = ln[len('transform = Transform3D('):-1]
                break
        if tm is None:
            if nl.startswith('building_'):
                bld_nodes.append((nome, None, b))
            continue
        v = [t.strip() for t in tm.split(',')]
        if len(v) < 12:
            continue
        key = (round(float(v[9]), 2), round(float(v[11]), 2))
        if nl.startswith('road_'):
            road.add(key)
        elif nl.startswith('building_'):
            bld.add(key)
            bld_nodes.append((nome, key, b))
        elif nl.startswith('base'):
            base.add(key)
        elif nl.startswith('local_') or nl.startswith('prop_'):
            ocupadas.add(key)
            chave = nl[len('local_'):] if nl.startswith('local_') else nl[len('prop_'):]
            presentes.add(chave)
            if nl.startswith('local_'):
                dir_ = DIRS.get((round(float(v[0])), round(float(v[6]))), '+z')
                local_pos[chave] = (key[0], key[1], dir_)
    return txt, road, base, bld, bld_nodes, ocupadas, presentes, local_pos


def rotacao(direcao):
    if direcao == '+x':
        return '0, 0, -1, 0, 1, 0, 1, 0, 0'
    if direcao == '-x':
        return '0, 0, 1, 0, 1, 0, -1, 0, 0'
    if direcao == '-z':
        return '-1, 0, 0, 0, 1, 0, 0, 0, -1'
    return '1, 0, 0, 0, 1, 0, 0, 0, 1'


def face_rua(cel, road):
    x, z = cel
    for dx, dz, d in ((0, 2, '+z'), (0, -2, '-z'), (2, 0, '+x'), (-2, 0, '-x')):
        if (x + dx, z + dz) in road:
            return d
    return '+z'


def escolhe(cels, n):
    escolhidos = []
    resto = sorted(cels)
    while resto and len(escolhidos) < n:
        if not escolhidos:
            melhor = resto[len(resto) // 2]
        else:
            melhor = max(resto, key=lambda c: min(
                (c[0] - e[0]) ** 2 + (c[1] - e[1]) ** 2 for e in escolhidos))
        escolhidos.append(melhor)
        resto.remove(melhor)
    return escolhidos


def fmt(v):
    if v == int(v):
        return str(int(v))
    return str(v)


def monta():
    txt, road, base, bld, bld_nodes, ocupadas, presentes, local_pos = le_cidade()
    faltando = [n for n in LOCAIS
                if n not in presentes and os.path.exists('Models/%s.glb' % n)]
    props_livres = [n for n in PROPS_LIVRES
                    if n not in presentes and os.path.exists('Models/%s.glb' % n)]
    props_perto = []
    for n, (local, dfrente, dlado) in PROPS_PERTO.items():
        if n in presentes or not os.path.exists('Models/%s.glb' % n):
            continue
        props_perto.append((n, local, dfrente, dlado))

    if not faltando and not props_livres and not props_perto:
        print('tudo injetado, nada a fazer')
        return

    ids = {}
    usados = set()
    for pedaco in txt.split('id="')[1:]:
        valor = pedaco.split('"')[0]
        if valor.endswith('_growside') and valor[:-9].isdigit():
            usados.add(int(valor[:-9]))
    base_local = max([u for u in usados if u >= 900 and u < 950] or [899]) + 1
    base_prop = max([u for u in usados if u >= 950] or [949]) + 1
    for i, nome in enumerate(faltando):
        ids[nome] = '%d_growside' % (base_local + i)
    for i, nome in enumerate(props_livres + [p[0] for p in props_perto]):
        ids[nome] = '%d_growside' % (base_prop + i)

    com_posicao = [(n, k, b) for (n, k, b) in bld_nodes
                   if k is not None and k not in ocupadas]
    alvos = escolhe([k for (n, k, b) in com_posicao], len(faltando))
    substituidos = {}
    resto = list(alvos)
    for (nome, key, bloco) in com_posicao:
        if key in resto:
            substituidos[key] = (nome, bloco)
            resto.remove(key)

    exts = ['[ext_resource type="PackedScene" path="res://Models/%s.glb" id="%s"]' % (n, ids[n])
            for n in faltando + props_livres + [p[0] for p in props_perto]]
    bloco_exts = '\n'.join(exts) + '\n'

    idx = len(txt)
    for tag in ('[sub_resource', '[node'):
        i = txt.find(tag)
        if i != -1:
            idx = min(idx, i)
    txt = txt[:idx] + bloco_exts + '\n' + txt[idx:]

    for key in alvos:
        if key in substituidos:
            nome, bloco = substituidos[key]
            txt = txt.replace('[node ' + bloco, '')

    nodes = []
    celula_local = dict(local_pos)
    for i, nome in enumerate(faltando):
        key = alvos[i]
        d = face_rua(key, road)
        x, z = key
        nodes.append('[node name="local_%s" parent="City Holder" instance=ExtResource("%s")]'
                     % (nome, ids[nome]))
        nodes.append('transform = Transform3D(%s, %s, 0, %s)' % (rotacao(d), fmt(x), fmt(z)))
        nodes.append('')
        celula_local[nome] = (x, z, d)
        ocupadas.add(key)
    livres = sorted(base - bld - ocupadas)
    for nome in props_livres:
        if not livres:
            break
        x, z = livres.pop(0)
        d = face_rua((x, z), road)
        nodes.append('[node name="prop_%s" parent="City Holder" instance=ExtResource("%s")]'
                     % (nome, ids[nome]))
        nodes.append('transform = Transform3D(%s, %s, 0, %s)' % (rotacao(d), fmt(x), fmt(z)))
        nodes.append('')
        ocupadas.add((x, z))
    DESLOC = {'+z': (0, 1), '-z': (0, -1), '+x': (1, 0), '-x': (-1, 0)}
    for nome, local, dfrente, dlado in props_perto:
        if local not in celula_local:
            print('  aviso: local_%s ausente, prop_%s pulado' % (local, nome))
            continue
        x, z, d = celula_local[local]
        dx, dz = DESLOC[d]
        bx, bz = x + dx * dfrente - dz * dlado, z + dz * dfrente - dx * dlado
        nodes.append('[node name="prop_%s" parent="City Holder" instance=ExtResource("%s")]'
                     % (nome, ids[nome]))
        nodes.append('transform = Transform3D(%s, %s, 0, %s)' % (rotacao(d), fmt(bx), fmt(bz)))
        nodes.append('')
    txt = txt.rstrip('\n') + '\n\n' + '\n'.join(nodes).rstrip('\n') + '\n'
    open(CAMINHO, 'w').write(txt)
    print('injetados: %d locais, %d props livres, %d props junto' % (
        len(faltando), len(props_livres), len(props_perto)))
    for nome in faltando:
        print('  local_%s @ %s' % (nome, celula_local.get(nome)))


monta()
