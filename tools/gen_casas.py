"""Construtores detalhados de casas e lojas (usados por gera_modelos_detalhados.py)."""
from modelos_detalhados import Mesh


def c(r, g, b):
    return (r, g, b)


GLASS = (0.45, 0.62, 0.78)
MARCO = (0.94, 0.91, 0.85)
MADEIRA = (0.45, 0.3, 0.2)


def escurecer(cor, f=0.8):
    return (cor[0] * f, cor[1] * f, cor[2] * f)


def casa_detalhada(m, w, d, h, parede, telhado, porta_c=MADEIRA, janela_c=GLASS,
                   marco=MARCO, andares=1, beiral=0.24, varanda=False, garagem=False,
                   chamine=True, flores=True, persiana=None, alicerce=(0.55, 0.52, 0.48),
                   eixo='z', awnings=False, torre=False):
    """Casa completa: alicerce, faixas, janelas com moldura/persiana/flor, porta,
    telhado com cumeeira/beiral, chamine, varanda e garagem."""
    base = 0.24
    h_total = h * andares
    m.use('wall')
    m.box(0, base / 2, 0, w + 0.1, base, d + 0.1, alicerce, tile=2.0)
    m.box(0, base + h_total / 2, 0, w, h_total, d, parede, tile=2.0)
    # cantoneiras e faixas
    for sx in (-1, 1):
        for sz in (-1, 1):
            m.use('wood')
            m.box(sx * (w / 2 - 0.06), base + h_total / 2, sz * (d / 2 - 0.06),
                  0.13, h_total, 0.13, marco, tile=1.0)
    if andares > 1:
        for a in range(1, andares):
            y = base + h * a
            m.use('wood')
            m.box(0, y, 0, w + 0.12, 0.14, d + 0.12, marco, tile=1.0)
    # friso superior
    m.use('wood')
    m.box(0, base + h_total - 0.04, 0, w + 0.16, 0.16, d + 0.16, marco, tile=1.0)
    m.use('wall')
    m.box(0, base + h_total + 0.06, 0, w + 0.24, 0.12, d + 0.24, escurecer(parede, 0.9), tile=2.0)

    # janelas por andar
    n_front = 2 if w < 2.6 else 3
    jan_w = min(0.62, w / (n_front * 2.2))
    jan_h = min(0.62, h * 0.42)
    xs = [(i - (n_front - 1) / 2.0) * (w / (n_front + 0.3)) for i in range(n_front)]
    for a in range(andares):
        cy = base + h * a + h * 0.58
        for k, x in enumerate(xs):
            if a == 0 and abs(x) < 0.45:
                continue
            m.janela(x, cy, d / 2, 'f', jan_w, jan_h, janela_c, marco, persiana,
                     flores and k % 2 == 0)
            m.janela(-x, cy, -d / 2, 'b', jan_w, jan_h, janela_c, marco, persiana, False)
        for sz in (-1, 1):
            for k in range(max(1, int(d / 1.6))):
                z = (k - (max(1, int(d / 1.6)) - 1) / 2.0) * 1.3
                m.janela(w / 2, cy, z, 'x', jan_w * 0.9, jan_h, janela_c, marco, persiana, False)
                m.janela(-w / 2, cy, z, 'i', jan_w * 0.9, jan_h, janela_c, marco, persiana, False)
    # porta e degraus
    porta_x = -w * 0.22 if not garagem else -w * 0.3
    dw = min(0.55, w * 0.24)
    dh = min(1.05, h * 0.72)
    m.porta(porta_x, base, d / 2, 'f', dw, dh, porta_c, marco)
    m.use('concrete')
    m.box(porta_x, base / 2, d / 2 + 0.32, dw + 0.5, base, 0.5, (0.62, 0.6, 0.56), tile=1.5)
    m.box(porta_x, 0.07, d / 2 + 0.62, dw + 0.72, 0.14, 0.36, (0.68, 0.66, 0.62), tile=1.5)
    # luz da porta
    m.use('neon')
    m.box(porta_x + dw * 0.7, base + dh + 0.1, d / 2 + 0.1, 0.12, 0.16, 0.1, (1.0, 0.9, 0.65))

    # garagem
    if garagem:
        gx = w * 0.26
        gw = min(1.15, w * 0.4)
        gh = min(h * 0.8, 1.15)
        m.use('metal')
        m.box(gx, base + gh / 2, d / 2 + 0.02, gw, gh, 0.08, (0.82, 0.83, 0.84), tile=1.5)
        for k in range(5):
            m.obox(gx, base + gh / 2, d / 2, 'f', 0, (k - 2) * gh * 0.19, 0.07, gw * 0.9, 0.035, 0.04, (0.66, 0.67, 0.68))
        m.use('wood')
        m.obox(gx, base + gh / 2, d / 2, 'f', 0, gh / 2 + 0.07, 0.08, gw + 0.16, 0.1, 0.14, marco)
        for s in (-1, 1):
            m.obox(gx, base + gh / 2, d / 2, 'f', s * (gw / 2 + 0.07), 0, 0.08, 0.1, gh, 0.14, marco)
        m.use('concrete')
        m.box(gx, 0.03, d / 2 + 1.0, gw + 0.5, 0.06, 1.9, (0.58, 0.58, 0.6), tile=2.0)

    # varanda
    if varanda:
        pw = w * 0.82
        pd = 1.05
        m.use('wood')
        m.box(0, base + 0.06, d / 2 + pd / 2, pw, 0.1, pd, escurecer(MADEIRA, 1.15), tile=1.0)
        for k in range(8):
            m.box(-pw / 2 + 0.12 + k * (pw - 0.24) / 7, base + 0.115, d / 2 + pd * 0.75, 0.05, 0.03, pd * 0.4, escurecer(MADEIRA, 1.3), tile=1.0)
        for sx in (-1, -0.34, 0.34, 1):
            px = sx * pw * 0.46
            m.use('wood')
            m.box(px, base + 0.55, d / 2 + pd - 0.08, 0.11, 1.0, 0.11, marco, tile=1.0)
            m.box(px, base + 0.12, d / 2 + pd - 0.08, 0.17, 0.08, 0.17, escurecer(marco, 0.9), tile=1.0)
        # corrimao e balausteres
        m.box(0, base + 0.92, d / 2 + pd - 0.08, pw * 0.96, 0.07, 0.09, marco, tile=1.0)
        m.box(0, base + 0.58, d / 2 + pd - 0.08, pw * 0.96, 0.05, 0.06, marco, tile=1.0)
        for s in (-1, 1):
            m.box(s * pw * 0.46, base + 0.92, d / 2 + pd / 2, 0.08, 0.07, pd - 0.1, marco, tile=1.0)
            m.box(s * pw * 0.46, base + 0.58, d / 2 + pd / 2, 0.06, 0.05, pd - 0.1, marco, tile=1.0)
            for k in range(4):
                m.box(s * pw * 0.46, base + 0.55, d / 2 + 0.15 + k * (pd - 0.3) / 4, 0.045, 0.75, 0.045, marco, tile=1.0)
        for k in range(int(pw / 0.24)):
            px = -pw * 0.44 + k * 0.24
            if abs(px) < 0.3:
                continue
            m.box(px, base + 0.75, d / 2 + pd - 0.08, 0.035, 0.34, 0.035, marco, tile=1.0)
        m.use('roof')
        m.box(0, base + 1.12, d / 2 + pd / 2, pw + 0.3, 0.08, pd + 0.35, escurecer(telhado, 0.95), tile=1.0)

    # telhado
    h_tel = (w if eixo == 'z' else d) * 0.3 + 0.12
    m.telhado(0, base + h_total + 0.12, 0, w, d, h_tel, telhado, parede, beiral, tile=1.5, eixo=eixo)
    if chamine:
        cx_c = w * 0.28
        cz_c = -d * 0.18
        m.use('brick')
        m.box(cx_c, base + h_total + h_tel * 0.55, cz_c, 0.3, h_tel * 1.2 + 0.5, 0.3, (0.62, 0.36, 0.28), tile=0.9)
        m.box(cx_c, base + h_total + h_tel * 1.1 + 0.3, cz_c, 0.38, 0.1, 0.38, (0.45, 0.43, 0.4), tile=1.0)
    if torre:
        m.use('wall')
        m.box(w * 0.3, base + h_total + 0.55, d * 0.25, 0.6, 1.1, 0.6, parede, tile=2.0)
        m.use('roof')
        m.telhado(w * 0.3, base + h_total + 1.1, d * 0.25, 0.6, 0.6, 0.45, telhado, parede, 0.12, tile=1.2)
        m.use('glass')
        m.box(w * 0.3, base + h_total + 0.6, d * 0.25 + 0.31, 0.26, 0.3, 0.03, GLASS)
    # aquecedor/ventilacao no telhado
    m.use('metal')
    m.box(-w * 0.22, base + h_total + h_tel * 0.42, -d * 0.1, 0.38, 0.3, 0.44, (0.75, 0.77, 0.8), tile=1.0)
    m.cyl(-w * 0.22, base + h_total + h_tel * 0.42 + 0.15, -d * 0.1, 0.16, 0.04, (0.3, 0.32, 0.35), seg=10)


def loja_detalhada(m, w, d, h, parede, letreiro_c, toldo_a, toldo_b, porta_c=MADEIRA,
                   letreiro_txt=(1.0, 1.0, 0.9), toldo=True, barras=False, extra='none',
                   andar_topo=False, parede_topo=None, telhado_c=None, placa_w=None):
    """Loja de rua detalhada: pilastras, vitrines, porta, toldo listrado, letreiro,
    luminarias, ar-condicionado, calha e detalhes por tipo (extra)."""
    base = 0.22
    m.use('wall')
    m.box(0, base / 2, 0, w + 0.08, base, d + 0.08, (0.5, 0.48, 0.45), tile=2.0)
    m.box(0, base + h / 2, 0, w, h, d, parede, tile=2.0)
    # pilastras
    m.use('brick')
    for sx in (-1, 1):
        m.box(sx * (w / 2 - 0.1), base + h / 2, d / 2, 0.24, h, 0.14, escurecer(parede, 0.82), tile=1.2)
        m.box(sx * (w / 2 + 0.02), base + h / 2, d / 2 - 0.15, 0.14, h, d - 0.05, escurecer(parede, 0.86), tile=2.0)
    # vitrine e porta
    door_x = w * 0.26
    dw = min(0.62, w * 0.2)
    dh = min(1.25, h * 0.74)
    vit_w = w * 0.5
    vit_x = -w * 0.14
    m.use('glass')
    m.box(vit_x, base + dh * 0.55, d / 2 + 0.02, vit_w, dh * 0.82, 0.05, GLASS)
    m.box(door_x, base + dh * 0.6, d / 2 + 0.02, dw * 0.5, dh * 0.7, 0.05, GLASS)
    m.use('metal')
    for u in (-vit_w / 2, 0, vit_w / 2):
        m.box(vit_x + u, base + dh * 0.55, d / 2 + 0.06, 0.055, dh * 0.86, 0.07, (0.24, 0.24, 0.26))
    for v in (0.14, 0.96):
        m.box(vit_x, base + dh * v, d / 2 + 0.06, vit_w, 0.055, 0.07, (0.24, 0.24, 0.26))
    if barras:
        m.use('metal')
        for k in range(9):
            m.box(vit_x - vit_w / 2 + (k + 0.5) * vit_w / 9, base + dh * 0.55, d / 2 + 0.11, 0.03, dh * 0.86, 0.03, (0.2, 0.21, 0.24))
        for k in range(3):
            m.box(vit_x, base + dh * (0.35 + k * 0.3), d / 2 + 0.12, vit_w, 0.03, 0.03, (0.2, 0.21, 0.24))
    # batente da porta
    m.use('wood')
    m.box(door_x, base + dh / 2, d / 2 + 0.04, dw, dh, 0.07, porta_c, tile=1.0)
    m.box(door_x, base + dh * 0.6, d / 2 + 0.085, dw * 0.5, dh * 0.62, 0.03, (0.3, 0.3, 0.32), tile=1.0)
    m.use('wood')
    for s in (-1, 1):
        m.box(door_x + s * (dw / 2 + 0.05), base + dh / 2, d / 2 + 0.07, 0.1, dh + 0.1, 0.14, MARCO, tile=1.0)
    m.box(door_x, base + dh + 0.08, d / 2 + 0.07, dw + 0.2, 0.12, 0.14, MARCO, tile=1.0)
    m.use('glass')
    m.box(door_x + dw * 0.32, base + dh * 0.5, d / 2 + 0.09, 0.04, 0.26, 0.04, (0.85, 0.85, 0.85))
    # degrau
    m.use('concrete')
    m.box(door_x, base / 2, d / 2 + 0.3, dw + 0.4, base, 0.5, (0.6, 0.58, 0.55), tile=1.5)

    # toldo
    if toldo:
        m.toldo(0, base + dh + 0.32, d / 2, 'f', w * 0.94, 0.95, toldo_a, toldo_b, listras=9, queda=0.3)

    # letreiro
    lw = placa_w or w * 0.72
    ly = base + dh + 0.72
    m.use('wood')
    m.box(0, ly, d / 2 + 0.1, lw + 0.16, 0.44, 0.1, (0.16, 0.14, 0.13), tile=1.0)
    m.use('neon' if extra in ('neon', 'cruz', 'burger') else 'fabric')
    m.box(0, ly, d / 2 + 0.16, lw, 0.32, 0.05, letreiro_c, tile=1.0)
    # "letras" simbolicas
    n_letras = max(3, int(lw / 0.24))
    for k in range(n_letras):
        lx = -lw * 0.4 + k * (lw * 0.8 / max(1, n_letras - 1))
        m.use('fabric')
        m.box(lx, ly, d / 2 + 0.195, lw * 0.5 / n_letras, 0.18, 0.03,
              letreiro_txt if k % 2 == 0 else escurecer(letreiro_txt, 0.72), tile=1.0)
    # luminarias sobre o letreiro
    m.use('metal')
    for sx in (-1, 1):
        m.box(sx * lw * 0.42, ly + 0.26, d / 2 + 0.1, 0.05, 0.05, 0.34, (0.22, 0.22, 0.24))
        m.use('neon')
        m.box(sx * lw * 0.42, ly + 0.26, d / 2 + 0.28, 0.14, 0.06, 0.14, (1.0, 0.9, 0.65))
        m.use('metal')

    # cornija e telhado plano com parapeito
    m.use('wood')
    m.box(0, base + h + 0.05, 0, w + 0.22, 0.14, d + 0.22, escurecer(parede, 0.8), tile=1.0)
    m.use('roof')
    m.box(0, base + h + 0.14, 0, w + 0.04, 0.08, d + 0.04, telhado_c or escurecer(parede, 0.65), tile=2.0)
    m.use('brick')
    m.box(0, base + h + 0.34, d / 2 + 0.02, w + 0.2, 0.32, 0.14, escurecer(parede, 0.85), tile=1.4)
    m.box(0, base + h + 0.34, -d / 2 - 0.02, w + 0.2, 0.32, 0.14, escurecer(parede, 0.85), tile=1.4)
    for sx in (-1, 1):
        m.box(sx * (w / 2 + 0.02), base + h + 0.34, 0, 0.14, 0.32, d + 0.2, escurecer(parede, 0.85), tile=1.4)
    # ar-condicionado e calha
    m.use('metal')
    for k, ax in enumerate((-0.26, 0.2)):
        m.box(ax * w, base + h + 0.3, -d * 0.15, 0.55, 0.36, 0.5, (0.72, 0.75, 0.78), tile=1.0)
        m.cyl(ax * w, base + h + 0.3, -d * 0.15 + 0.26, 0.15, 0.03, (0.25, 0.27, 0.3), seg=10, eixo='z')
    m.cyl(w / 2 + 0.14, base, d / 2 - 0.04, 0.055, h + 0.15, (0.55, 0.57, 0.6), seg=8)

    # andar de cima (sobrado)
    if andar_topo:
        pc = parede_topo or escurecer(parede, 0.95)
        m.use('wall')
        m.box(0, base + h + 0.5 + 1.0, 0, w * 0.98, 2.0, d * 0.94, pc, tile=2.0)
        m.use('wood')
        m.box(0, base + h + 0.52 + 2.0, 0, w + 0.12, 0.14, d + 0.08, MARCO, tile=1.0)
        for x in (-w * 0.26, 0, w * 0.26):
            m.janela(x, base + h + 1.55, d * 0.47, 'f', 0.5, 0.62, GLASS, MARCO, None, False)
            m.box(x, base + h + 0.64, d * 0.47 + 0.2, 0.6, 0.08, 0.4, MARCO, tile=1.0)
        for x in (-w * 0.26, w * 0.26):
            m.janela(x, base + h + 1.55, -d * 0.47, 'b', 0.5, 0.62, GLASS, MARCO, None, False)
        m.telhado(0, base + h + 0.58 + 2.0, 0, w * 0.98, d * 0.94, 0.65, telhado_c or escurecer(parede, 0.7), pc, 0.2, tile=1.5)

    # extras por tipo
    if extra == 'crates':
        m.use('wood')
        for k, (x, s) in enumerate(((-w * 0.32, 0.36), (-w * 0.24, 0.42), (w * 0.08, 0.34))):
            for j in range(2 if k == 0 else 1):
                m.box(x, base + s / 2 + j * s * 0.7, d / 2 + 0.55, s, s * 0.7, s, (0.62, 0.45, 0.28), tile=0.7)
                m.use('foliage')
                m.box(x, base + s * 0.72 + j * s * 0.7, d / 2 + 0.55, s * 0.84, 0.1, s * 0.84, (0.85, 0.35, 0.2), tile=1.0)
                m.use('wood')
    elif extra == 'cruz':
        m.use('neon')
        m.box(0.06, base + h + 0.62, d / 2 + 0.16, 0.16, 0.72, 0.08, (0.25, 1.0, 0.45))
        m.box(0.06, base + h + 0.62, d / 2 + 0.17, 0.62, 0.16, 0.08, (0.25, 1.0, 0.45))
    elif extra == 'burger':
        m.use('metal')
        m.cyl(-w * 0.3, base + h * 0.7, -d * 0.2, 0.1, h * 0.3 + 0.35, (0.62, 0.64, 0.66), seg=10)
        m.box(-w * 0.3, base + h + 0.5, -d * 0.2, 0.34, 0.12, 0.34, (0.5, 0.52, 0.55), tile=1.0)
        m.use('neon')
        m.box(w * 0.18, base + h + 0.62, d / 2 + 0.16, 0.9, 0.3, 0.08, (1.0, 0.55, 0.15))
        m.box(w * 0.32, base + h + 0.35, d / 2 + 0.16, 0.3, 0.3, 0.08, (0.95, 0.2, 0.2))
    elif extra == 'flores':
        m.use('wood')
        for sx in (-1, 1):
            x = sx * w * 0.4
            m.box(x, base + 0.28, d / 2 + 0.42, 0.42, 0.36, 0.36, (0.42, 0.3, 0.2), tile=0.8)
            m.use('foliage')
            for k in range(4):
                m.esfera(x + (k - 1.5) * 0.1, base + 0.52, d / 2 + 0.42 + (k % 2) * 0.06, 0.09, 0.09, 0.09,
                         (0.9, 0.35 + 0.1 * (k % 2), 0.45), seg=6, rings=4)
            m.use('wood')
    elif extra == 'carne':
        m.use('neon')
        m.box(0, base + h + 0.62, d / 2 + 0.16, 0.5, 0.5, 0.08, (0.95, 0.25, 0.2))
        m.use('metal')
        m.box(-w * 0.3, base + h * 0.7, -d * 0.2, 0.14, h * 0.3 + 0.35, 0.14, (0.6, 0.62, 0.66), tile=1.0)
    elif extra == 'neon':
        m.use('neon')
        for k in range(4):
            m.box(-w * 0.3 + k * w * 0.2, base + h + 0.62, d / 2 + 0.17, 0.1, 0.42, 0.06, (1.0, 0.35, 0.75))
    # vaso/lixeira lateral
    m.use('metal')
    m.cyl(w / 2 - 0.35, 0, d / 2 + 0.42, 0.16, 0.5, (0.3, 0.33, 0.36), seg=10)
    m.cyl(w / 2 - 0.35, 0.5, d / 2 + 0.42, 0.18, 0.05, (0.22, 0.24, 0.26), seg=10)
