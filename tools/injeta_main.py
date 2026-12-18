"""Injeta os modelos ocos do GROWSIDE na cidade do Main.tscn.

Substitui 10 predios genericos pelos locais do Growside (mesma celula,
virados pra rua mais proxima) e coloca props pequenos nas celulas livres.
Idempotente: nao duplica se ja existir.
"""

CAMINHO = 'scenes/Main.tscn'

LOCAIS = [
    'trailer_nino', 'adega', 'bar_sinuca', 'mercado_banca', 'ponto_onibus',
    'kitnet', 'casa_quebrada', 'cobertura', 'estufa', 'celeiro',
]

BASE_ID = '10_pb578'


def le_cidade():
    txt = open(CAMINHO).read()
    blocks = txt.split('[node ')
    road, base, bld, bld_nodes = set(), set(), set(), []
    for b in blocks[1:]:
        lines = b.splitlines()
        hdr = lines[0]
        if 'parent="City Holder"' not in hdr:
            continue
        tm = None
        for ln in lines:
            if ln.startswith('transform = Transform3D(') and ln.endswith(')'):
                tm = ln[len('transform = Transform3D('):-1]
                break
        nome = hdr.split('name="')[1].split('"')[0]
        nl = nome.lower()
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
    return txt, road, base, bld, bld_nodes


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
            melhor = resto[0]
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
    txt, road, base, bld, bld_nodes = le_cidade()
    if 'local_trailer_nino' in txt:
        print('ja injetado, nada a fazer')
        return
    com_posicao = [(n, k, b) for (n, k, b) in bld_nodes if k is not None]
    alvos = escolhe([k for (n, k, b) in com_posicao], len(LOCAIS))
    substituidos = {}
    resto = list(alvos)
    for (nome, key, bloco) in com_posicao:
        if key in resto:
            substituidos[key] = (nome, bloco)
            resto.remove(key)

    exts = []
    for i, nome in enumerate(LOCAIS):
        exts.append('[ext_resource type="PackedScene" path="res://Models/%s.glb" id="%s"]'
                    % (nome, ext_id(i)))
    props = [('prop_cerca_cowboy', 'cerca_cowboy'), ('prop_placa_smokeway', 'placa_smokeway'),
             ('prop_esquina_banca', 'esquina_banca')]
    for i, (nodo, arq) in enumerate(props):
        exts.append('[ext_resource type="PackedScene" path="res://Models/%s.glb" id="%s"]'
                    % (arq, ext_id(50 + i)))
    bloco_exts = '\n'.join(exts) + '\n'

    marcador = '[node name="Main" type="Node3D"]'
    idx = txt.index(marcador)
    txt = txt[:idx] + bloco_exts + '\n' + txt[idx:]

    for key in alvos:
        nome, bloco = substituidos[key]
        txt = txt.replace(bloco, '')

    nodes = []
    for i, nome in enumerate(LOCAIS):
        key = alvos[i]
        d = face_rua(key, road)
        x, z = key
        nodes.append('[node name="local_%s" parent="City Holder" instance=ExtResource("%s")]'
                     % (nome, ext_id(i)))
        nodes.append('transform = Transform3D(%s, %s, 0, %s)' % (rotacao(d), fmt(x), fmt(z)))
        nodes.append('')
    livres = sorted(base - bld)
    usos = []
    for i, (nodo, arq) in enumerate(props):
        if i < len(livres):
            x, z = livres[i]
            d = face_rua((x, z), road)
        else:
            x, z = alvos[i % len(alvos)]
            x = x + 2.6
            d = '+z'
        usos.append((nodo, x, z, d))
    for nodo, x, z, d in usos:
        nodes.append('[node name="%s" parent="City Holder" instance=ExtResource("%s")]'
                     % (nodo, ext_id(50 + [p for p, a in props].index(nodo))))
        nodes.append('transform = Transform3D(%s, %s, 0, %s)' % (rotacao(d), fmt(x), fmt(z)))
        nodes.append('')
    txt = txt.rstrip('\n') + '\n\n' + '\n'.join(nodes).rstrip('\n') + '\n'
    open(CAMINHO, 'w').write(txt)
    print('substituidos %d predios por locais:' % len(alvos))
    for i, nome in enumerate(LOCAIS):
        print(' ', nome, '@', alvos[i], 'face', face_rua(alvos[i], road))
    print('props:', usos)


monta()
