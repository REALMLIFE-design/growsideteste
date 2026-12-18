"""Injeta os modelos ocos do GROWSIDE na cidade do Main.tscn.

Onda 1: 10 locais substituindo predios genericos.
Onda 2: casarao do Comendador, lava-jato, pedagio da Da Mare e palco do baile,
mais um barril na beira da rua em frente ao lava-jato.
Idempotente: cada local so entra se o no ainda nao existir.
"""

CAMINHO = 'scenes/Main.tscn'

LOCAIS = [
    'trailer_nino', 'adega', 'bar_sinuca', 'mercado_banca', 'ponto_onibus',
    'kitnet', 'casa_quebrada', 'cobertura', 'estufa', 'celeiro',
    'casarao_comendador', 'lava_jato', 'pedagio_damare', 'palco_baile',
    'banco_brisa', 'garagem_smokeway', 'mansao_dona_sol',
]

PROPS = ['barril', 'caixa_eletronico']

BASE_ID = '10_pb578'


def le_cidade():
    txt = open(CAMINHO).read()
    blocks = txt.split('[node ')
    road, base, bld, bld_nodes, ocupadas = set(), set(), set(), [], set()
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
    return txt, road, base, bld, bld_nodes, ocupadas


def rotacao(direcao):
    if direcao == '+x':
        return '0, 0, -1, 0, 1, 0, 1, 0, 0'
    if direcao == '-x':
        return '0, 0, 1, 0, 1, 0, -1, 0, 0'
    if direcao == '-z':
        return '-1, 0, 0, 0, 1, 0, 0, 0, -1'
    return '1, 0, 0, 0, 1, 0, 0, 0, 1'


DESLOCAMENTO = {'+z': (0, 1), '-z': (0, -1), '+x': (1, 0), '-x': (-1, 0)}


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


def ext_id(i):
    return '9%02d_growside' % i


def fmt(v):
    if v == int(v):
        return str(int(v))
    return str(v)


def monta():
    txt, road, base, bld, bld_nodes, ocupadas = le_cidade()
    faltando = [n for n in LOCAIS if ('local_%s' % n) not in txt]
    faltando_props = [n for n in PROPS if ('prop_%s' % n) not in txt]
    if not faltando and not faltando_props:
        print('tudo injetado, nada a fazer')
        return

    com_posicao = [(n, k, b) for (n, k, b) in bld_nodes
                   if k is not None and k not in ocupadas]
    alvos = escolhe([k for (n, k, b) in com_posicao], len(faltando))
    substituidos = {}
    resto = list(alvos)
    for (nome, key, bloco) in com_posicao:
        if key in resto:
            substituidos[key] = (nome, bloco)
            resto.remove(key)

    exts = []
    ids = {}
    proximo = 0
    for nome in faltando:
        ids[nome] = ext_id(proximo)
        exts.append('[ext_resource type="PackedScene" path="res://Models/%s.glb" id="%s"]'
                    % (nome, ids[nome]))
        proximo += 1
    for nome in faltando_props:
        ids[nome] = ext_id(proximo)
        exts.append('[ext_resource type="PackedScene" path="res://Models/%s.glb" id="%s"]'
                    % (nome, ids[nome]))
        proximo += 1
    bloco_exts = '\n'.join(exts) + '\n'

    marcador = '[node name="Main" type="Node3D"]'
    idx = txt.index(marcador)
    txt = txt[:idx] + bloco_exts + '\n' + txt[idx:]

    for key in alvos:
        if key in substituidos:
            nome, bloco = substituidos[key]
            txt = txt.replace(bloco, '')

    nodes = []
    for i, nome in enumerate(faltando):
        key = alvos[i]
        d = face_rua(key, road)
        x, z = key
        nodes.append('[node name="local_%s" parent="City Holder" instance=ExtResource("%s")]'
                     % (nome, ids[nome]))
        nodes.append('transform = Transform3D(%s, %s, 0, %s)' % (rotacao(d), fmt(x), fmt(z)))
        nodes.append('')
        ocupadas.add(key)
        if nome == 'lava_jato' and 'barril' in faltando_props:
            dx, dz = DESLOCAMENTO[d]
            bx, bz = x + dx * 1.4, z + dz * 1.4
            nodes.append('[node name="prop_barril" parent="City Holder" instance=ExtResource("%s")]'
                         % ids['barril'])
            nodes.append('transform = Transform3D(1, 0, 0, 0, 1, 0, 0, 0, 1, %s, 0, %s)'
                         % (fmt(bx), fmt(bz)))
            nodes.append('')
            faltando_props.remove('barril')
        if nome == 'banco_brisa' and 'caixa_eletronico' in faltando_props:
            dx, dz = DESLOCAMENTO[d]
            bx, bz = x + dx * 1.4 - dz * 0.7, z + dz * 1.4 - dx * 0.7
            nodes.append('[node name="prop_caixa_eletronico" parent="City Holder" instance=ExtResource("%s")]'
                         % ids['caixa_eletronico'])
            nodes.append('transform = Transform3D(%s, %s, 0, %s)' % (rotacao(d), fmt(bx), fmt(bz)))
            nodes.append('')
            faltando_props.remove('caixa_eletronico')
    for nome in faltando_props:
        livres = sorted(base - bld - ocupadas)
        if livres:
            x, z = livres[0]
            d = face_rua((x, z), road)
            ocupadas.add((x, z))
        else:
            x, z = alvos[0][0] + 2.6, alvos[0][1]
            d = '+z'
        nodes.append('[node name="prop_%s" parent="City Holder" instance=ExtResource("%s")]'
                     % (nome, ids[nome]))
        nodes.append('transform = Transform3D(%s, %s, 0, %s)' % (rotacao(d), fmt(x), fmt(z)))
        nodes.append('')
    txt = txt.rstrip('\n') + '\n\n' + '\n'.join(nodes).rstrip('\n') + '\n'
    open(CAMINHO, 'w').write(txt)
    print('injetados agora:', faltando, '+ props:', faltando_props or ['barril (junto ao lava-jato)'])
    for i, nome in enumerate(faltando):
        print(' ', nome, '@', alvos[i], 'face', face_rua(alvos[i], road))


monta()
