"""Veiculos detalhados: picape, van, conversivel, carro antigo, harley e carrinho."""
import math
from modelos_detalhados import Mesh
from gen_casas import escurecer, GLASS, MARCO, MADEIRA

MODELOS = {}


def reg(path, fn, tex='metal', tint=(1.0, 1.0, 1.0), rough=0.5, metal=0.35, **kw):
    MODELOS[path] = (fn, dict(texture=tex, tint=tint, roughness=rough, metallic=metal, **kw))


def _rodas(m, x, eixo_z, bitola, r=0.34, larg=0.2):
    for sz in (-eixo_z, eixo_z):
        for sx in (-1, 1):
            m.roda(sx * bitola, r, sz, r, larg)
            # para-lama
            m.use('metal')
            m.box(sx * bitola, r + r * 0.82, sz, larg + 0.08, 0.1, r * 2.15, (0.22, 0.22, 0.24), tile=1.0)


def _farol(m, x, y, z, frente=1, cor=(1.0, 0.94, 0.75), traseiro=False):
    m.use('metal')
    m.cyl(x, y, z, 0.1, 0.06, (0.7, 0.72, 0.74) if not traseiro else (0.4, 0.2, 0.2), seg=10, eixo='z')
    m.use('neon')
    m.cyl(x, y, z + 0.03 * frente, 0.075, 0.03, cor, seg=10, eixo='z')


def pickup(m, cor=(0.72, 0.2, 0.16), conversivel=False, nome='pickup'):
    w, comp = 1.78, 4.0
    base = 0.42
    # chassi e carroceria inferior
    m.use('metal')
    m.box(0, base - 0.06, 0, w * 0.86, 0.16, comp * 0.92, (0.16, 0.16, 0.18), tile=1.0)
    m.use('fabric')
    m.box(0, base + 0.22, 0, w, 0.44, comp * 0.92, cor, tile=1.4)
    # capo
    m.box(0, base + 0.46, comp * 0.3, w * 0.9, 0.16, comp * 0.3, cor, tile=1.4)
    m.box(0, base + 0.55, comp * 0.29, w * 0.6, 0.04, comp * 0.24, escurecer(cor, 1.18), tile=1.4)
    # cabine
    cab_z = comp * 0.02
    m.use('fabric')
    m.box(0, base + 0.68, cab_z, w * 0.9, 0.5, comp * 0.34, cor, tile=1.4)
    m.use('metal')
    m.box(0, base + 0.95, cab_z, w * 0.94, 0.09, comp * 0.38, escurecer(cor, 0.82), tile=1.2)
    # para-brisa e vidros laterais
    m.use('glass')
    m.box(0, base + 0.68, cab_z + comp * 0.18, w * 0.76, 0.42, 0.04, GLASS)
    for sx in (-1, 1):
        m.box(sx * w * 0.455, base + 0.68, cab_z, 0.03, 0.4, comp * 0.28, GLASS)
    m.use('metal')
    for sx in (-1, 1):
        m.box(sx * w * 0.455, base + 0.68, cab_z - comp * 0.15, 0.05, 0.46, 0.05, escurecer(cor, 0.8), tile=1.0)
        # retrovisor
        m.box(sx * (w * 0.55), base + 0.72, cab_z + comp * 0.16, 0.12, 0.1, 0.06, (0.2, 0.2, 0.22), tile=1.0)
        m.box(sx * (w * 0.455), base + 0.52, cab_z + comp * 0.06, 0.02, 0.025, comp * 0.18, (0.14, 0.14, 0.16), tile=1.0)
    # caçamba
    if not conversivel:
        bz = -comp * 0.27
        m.use('fabric')
        m.box(0, base + 0.3, bz, w, 0.56, comp * 0.4, cor, tile=1.4)
        m.use('fabric')
        m.box(0, base + 0.56, bz, w * 0.84, 0.06, comp * 0.36, (0.2, 0.2, 0.22), tile=1.4)
        for sx in (-1, 1):
            m.use('fabric')
            m.box(sx * w * 0.46, base + 0.62, bz, 0.07, 0.14, comp * 0.4, escurecer(cor, 0.85), tile=1.2)
        m.use('fabric')
        m.box(0, base + 0.62, bz - comp * 0.2, w * 0.92, 0.14, 0.06, escurecer(cor, 0.9), tile=1.2)
        # caixa na cacamba
        m.use('wood')
        m.box(-0.3, base + 0.7, bz, 0.46, 0.2, 0.6, (0.58, 0.42, 0.26), tile=0.9)
        m.box(0.34, base + 0.66, bz + 0.1, 0.38, 0.12, 0.44, (0.5, 0.36, 0.22), tile=0.9)
    else:
        # capota aberta: banco traseiro e aros
        m.use('fabric')
        m.box(0, base + 0.52, -comp * 0.16, w * 0.78, 0.2, comp * 0.2, (0.32, 0.22, 0.18), tile=1.0)
        m.box(0, base + 0.74, -comp * 0.22, w * 0.78, 0.34, 0.14, (0.26, 0.18, 0.15), tile=1.0)
        m.use('metal')
        for sx in (-1, 1):
            m.box(sx * w * 0.45, base + 0.78, cab_z - comp * 0.12, 0.05, 0.62, 0.05, escurecer(cor, 0.8), tile=1.0)
        m.box(0, base + 1.08, cab_z - comp * 0.12, w * 0.94, 0.05, 0.05, escurecer(cor, 0.8), tile=1.0)
    # rodas
    _rodas(m, 0, comp * 0.27, w / 2 - 0.02, 0.35, 0.22)
    # para-choques e grade
    m.use('metal')
    m.box(0, base + 0.08, comp * 0.48, w * 1.02, 0.16, 0.14, (0.66, 0.68, 0.72), tile=1.2)
    m.box(0, base + 0.08, -comp * 0.48, w * 1.02, 0.16, 0.14, (0.66, 0.68, 0.72), tile=1.2)
    for k in range(5):
        m.box(-w * 0.3 + k * w * 0.15, base + 0.3, comp * 0.465, 0.05, 0.24, 0.04, (0.24, 0.24, 0.27), tile=1.0)
    m.use('metal')
    m.box(0, base + 0.3, comp * 0.455, w * 0.68, 0.03, 0.05, (0.72, 0.74, 0.78), tile=1.0)
    # farois, lanternas, placa
    for sx in (-1, 1):
        _farol(m, sx * w * 0.37, base + 0.36, comp * 0.47, 1, (1.0, 0.94, 0.74))
        _farol(m, sx * w * 0.38, base + 0.34, -comp * 0.465, -1, (1.0, 0.2, 0.15), traseiro=True)
    m.use('fabric')
    m.box(0, base + 0.26, -comp * 0.49, 0.42, 0.14, 0.03, (0.94, 0.94, 0.88), tile=1.0)
    m.use('fabric')
    m.box(0, base + 0.26, comp * 0.492, 0.42, 0.14, 0.03, (0.94, 0.94, 0.88), tile=1.0)
    # escape
    m.use('metal')
    m.cyl(w * 0.42, base - 0.1, -comp * 0.42, 0.055, 0.5, (0.5, 0.52, 0.55), seg=8, eixo='z')
    # tanque
    m.use('fabric')
    m.box(w * 0.42, base + 0.02, comp * 0.1, 0.08, 0.22, 0.6, escurecer(cor, 0.72), tile=1.0)


def van(m, cor=(0.86, 0.86, 0.82), carga=False):
    w, comp = 1.95, 4.6
    base = 0.4
    m.use('metal')
    m.box(0, base - 0.04, 0, w * 0.86, 0.16, comp * 0.9, (0.16, 0.16, 0.18), tile=1.0)
    # corpo
    m.use('fabric')
    m.box(0, base + 0.62, -comp * 0.1, w, 1.24, comp * 0.72, cor, tile=1.6)
    # cabine
    m.box(0, base + 0.52, comp * 0.3, w * 0.94, 1.0, comp * 0.26, cor, tile=1.6)
    m.box(0, base + 0.1, comp * 0.2, w * 0.96, 0.5, comp * 0.3, escurecer(cor, 0.92), tile=1.6)
    m.use('metal')
    m.box(0, base + 1.24, -comp * 0.1, w + 0.02, 0.08, comp * 0.74, escurecer(cor, 0.8), tile=1.2)
    m.box(0, base + 1.05, comp * 0.3, w * 0.96, 0.08, comp * 0.25, escurecer(cor, 0.82), tile=1.2)
    # para-brisa
    m.use('glass')
    m.box(0, base + 0.72, comp * 0.43, w * 0.8, 0.5, 0.04, GLASS)
    for sx in (-1, 1):
        m.box(sx * w * 0.48, base + 0.76, comp * 0.33, 0.04, 0.44, comp * 0.13, GLASS)
    if carga:
        m.use('fabric')
        m.box(0, base + 0.64, -comp * 0.1, w * 0.98, 1.18, comp * 0.66, cor, tile=1.6)
        m.use('metal')
        for k in range(6):
            m.box(-w * 0.44 + k * w * 0.176, base + 1.24, -comp * 0.1, 0.03, 0.05, comp * 0.62, escurecer(cor, 0.78), tile=1.0)
        m.box(0, base + 0.64, -comp * 0.44, w * 0.9, 1.1, 0.05, escurecer(cor, 0.9), tile=1.4)
        m.box(0, base + 0.64, -comp * 0.47, 0.05, 1.1, 0.06, (0.3, 0.3, 0.32), tile=1.0)
        for sx in (-1, 1):
            m.box(sx * w * 0.33, base + 0.64, -comp * 0.445, 0.06, 1.1, 0.03, (0.3, 0.3, 0.32), tile=1.0)
    else:
        # janelas laterais e porta deslizante
        for sx in (-1, 1):
            for k, z in enumerate((-comp * 0.28, -comp * 0.08)):
                m.use('glass')
                m.box(sx * w * 0.5, base + 0.84, z, 0.04, 0.44, comp * 0.15, GLASS)
                m.use('metal')
                m.box(sx * w * 0.5, base + 0.84, z, 0.045, 0.04, comp * 0.16, (0.3, 0.3, 0.32), tile=1.0)
        m.use('metal')
        m.box(-w * 0.5, base + 0.5, 0, 0.03, 1.1, 0.03, (0.4, 0.4, 0.42), tile=1.0)
        m.box(w * 0.5, base + 0.5, 0, 0.03, 1.1, 0.03, (0.4, 0.4, 0.42), tile=1.0)
    # rodas
    _rodas(m, 0, comp * 0.3, w / 2 - 0.02, 0.37, 0.24)
    # para-choques
    m.use('metal')
    m.box(0, base + 0.02, comp * 0.47, w * 1.02, 0.2, 0.16, (0.66, 0.68, 0.72), tile=1.2)
    m.box(0, base + 0.02, -comp * 0.47, w * 1.02, 0.2, 0.16, (0.66, 0.68, 0.72), tile=1.2)
    for k in range(4):
        m.box(-w * 0.26 + k * w * 0.17, base + 0.44, comp * 0.432, 0.07, 0.16, 0.04, (0.24, 0.24, 0.27), tile=1.0)
    # farois
    for sx in (-1, 1):
        _farol(m, sx * w * 0.38, base + 0.5, comp * 0.44, 1)
        _farol(m, sx * w * 0.4, base + 0.42, -comp * 0.47, -1, (1.0, 0.2, 0.15), traseiro=True)
        m.box(sx * w * 0.56, base + 0.74, comp * 0.38, 0.14, 0.16, 0.07, (0.2, 0.2, 0.22), tile=1.0)
    m.use('fabric')
    m.box(0, base + 0.32, -comp * 0.475, 0.44, 0.14, 0.03, (0.94, 0.94, 0.88), tile=1.0)
    # placa e bagageiro
    m.use('metal')
    for k in range(4):
        m.box(0, base + 1.32, -comp * 0.32 + k * comp * 0.13, w * 0.8, 0.04, 0.05, (0.3, 0.32, 0.35), tile=1.0)
    for sx in (-1, 1):
        m.box(sx * w * 0.4, base + 1.32, -comp * 0.14, 0.05, 0.07, comp * 0.42, (0.3, 0.32, 0.35), tile=1.0)
    # escape
    m.cyl(w * 0.42, base - 0.08, -comp * 0.42, 0.05, 0.45, (0.5, 0.52, 0.55), seg=8, eixo='z')


def conversivel(m, cor=(0.78, 0.2, 0.18)):
    pickup(m, cor=cor, conversivel=True)
    # capota recolhida
    m.use('fabric')
    m.box(0, 0.76, -0.85, 1.5, 0.14, 0.3, (0.22, 0.2, 0.18), tile=1.0)
    m.box(0, 0.7, -0.98, 1.46, 0.1, 0.12, (0.18, 0.16, 0.15), tile=1.0)


def carro_antigo(m):
    cor = (0.14, 0.16, 0.18)
    w, comp = 1.7, 3.8
    base = 0.5
    m.use('metal')
    m.box(0, base - 0.06, 0, w * 0.8, 0.14, comp * 0.86, (0.16, 0.16, 0.18), tile=1.0)
    # corpo com estribos
    m.use('fabric')
    m.box(0, base + 0.24, 0, w * 0.82, 0.42, comp * 0.9, cor, tile=1.2)
    for sx in (-1, 1):
        m.box(sx * w * 0.48, base + 0.06, 0, 0.2, 0.08, comp * 0.62, (0.2, 0.2, 0.22), tile=1.0)
        # para-lamas arredondados
        for z in (-comp * 0.29, comp * 0.29):
            m.cyl(sx * w * 0.44, base + 0.06, z, 0.46, 0.22, escurecer(cor, 0.9), seg=12, eixo='x', tampas=True)
    # capo longo e grade
    m.use('fabric')
    m.box(0, base + 0.5, comp * 0.3, w * 0.62, 0.18, comp * 0.28, cor, tile=1.2)
    m.box(0, base + 0.42, comp * 0.42, w * 0.5, 0.28, comp * 0.1, cor, tile=1.2)
    m.use('metal')
    for k in range(9):
        m.box(-w * 0.22 + k * w * 0.055, base + 0.42, comp * 0.475, 0.025, 0.26, 0.04, (0.82, 0.82, 0.76), tile=1.0)
    m.box(0, base + 0.26, comp * 0.49, w * 0.74, 0.09, 0.1, (0.7, 0.7, 0.66), tile=1.0)
    m.box(0, base + 0.26, -comp * 0.49, w * 0.74, 0.09, 0.1, (0.7, 0.7, 0.66), tile=1.0)
    # cabine estreita com vidros
    m.use('fabric')
    m.box(0, base + 0.74, -comp * 0.08, w * 0.72, 0.5, comp * 0.34, cor, tile=1.2)
    m.use('metal')
    m.box(0, base + 1.0, -comp * 0.08, w * 0.76, 0.07, comp * 0.36, escurecer(cor, 0.75), tile=1.0)
    m.use('glass')
    m.box(0, base + 0.76, -comp * 0.08 + comp * 0.17, w * 0.58, 0.34, 0.04, GLASS)
    m.box(0, base + 0.76, -comp * 0.08 - comp * 0.17, w * 0.58, 0.3, 0.04, GLASS)
    for sx in (-1, 1):
        m.box(sx * w * 0.365, base + 0.76, -comp * 0.08, 0.03, 0.32, comp * 0.26, GLASS)
        m.box(sx * w * 0.37, base + 0.76, -comp * 0.08, 0.05, 0.4, 0.05, escurecer(cor, 0.8), tile=1.0)
    # rodas com raios
    for sx in (-1, 1):
        for z in (-comp * 0.29, comp * 0.29):
            m.use('metal')
            m.cyl(sx * (w / 2 - 0.02) - 0.09, 0.36, z, 0.36, 0.18, (0.1, 0.1, 0.11), seg=14, eixo='x')
            m.cyl(sx * (w / 2 - 0.02) - 0.1, 0.36, z, 0.2, 0.2, (0.84, 0.82, 0.7), seg=12, eixo='x')
            m.cyl(sx * (w / 2 - 0.02) - 0.11, 0.36, z, 0.08, 0.22, (0.5, 0.5, 0.52), seg=8, eixo='x')
    # farois redondos, lanternas e pneu sobressalente
    for sx in (-1, 1):
        m.use('metal')
        m.cyl(sx * w * 0.3, base + 0.52, comp * 0.4, 0.13, 0.12, (0.86, 0.84, 0.72), seg=12, eixo='z')
        m.use('neon')
        m.cyl(sx * w * 0.3, base + 0.52, comp * 0.465, 0.105, 0.02, (1.0, 0.94, 0.72), seg=12, eixo='z')
        m.use('neon')
        m.box(sx * w * 0.3, base + 0.5, -comp * 0.46, 0.1, 0.16, 0.03, (1.0, 0.2, 0.14))
    m.use('metal')
    m.cyl(0, base + 0.36, -comp * 0.5, 0.33, 0.16, (0.1, 0.1, 0.11), seg=14, eixo='z')
    m.cyl(0, base + 0.36, -comp * 0.51, 0.2, 0.06, (0.8, 0.78, 0.66), seg=12, eixo='z')
    # friso cromado e placa
    m.box(0, base + 0.46, comp * 0.2, 0.05, 0.03, comp * 0.54, (0.82, 0.8, 0.68), tile=1.0)
    m.use('fabric')
    m.box(0, base + 0.24, -comp * 0.485, 0.4, 0.13, 0.03, (0.94, 0.94, 0.88), tile=1.0)
    m.box(0, base + 0.24, comp * 0.495, 0.4, 0.13, 0.03, (0.94, 0.94, 0.88), tile=1.0)
    # buzina
    m.use('metal')
    m.cyl(sx * w * 0.26, base + 0.6, comp * 0.42, 0.035, 0.2, (0.8, 0.78, 0.66), seg=8, eixo='z')


def harley(m):
    # moto custom: motor, tanque, escapamentos e cromo
    cor = (0.12, 0.12, 0.14)
    m.use('metal')
    m.roda(0, 0.34, -0.72, 0.36, 0.18)
    m.roda(0, 0.32, 0.74, 0.32, 0.14)
    m.use('metal')
    # motor com aletas
    m.box(0, 0.38, 0, 0.38, 0.38, 0.44, (0.3, 0.31, 0.34), tile=1.0)
    for k in range(5):
        m.box(0, 0.25 + k * 0.075, 0, 0.46, 0.03, 0.5, (0.5, 0.52, 0.55), tile=1.0)
    m.cyl(0.1, 0.42, 0.3, 0.14, 0.16, (0.4, 0.42, 0.45), seg=10, eixo='x')
    m.cyl(-0.1, 0.42, 0.3, 0.14, 0.16, (0.4, 0.42, 0.45), seg=10, eixo='x')
    # tanque
    m.use('fabric')
    m.esfera(0, 0.82, 0.08, 0.24, 0.2, 0.44, (0.14, 0.14, 0.18), seg=10, rings=6)
    m.use('metal')
    m.box(0, 0.85, 0.08, 0.1, 0.24, 0.6, (0.78, 0.12, 0.14), tile=1.0)
    m.cyl(0, 0.95, 0.08, 0.07, 0.05, (0.78, 0.78, 0.8), seg=8)
    # banco e traseira
    m.use('fabric')
    m.box(0, 0.74, -0.3, 0.3, 0.12, 0.42, (0.16, 0.12, 0.1), tile=1.0)
    m.box(0, 0.86, -0.62, 0.34, 0.34, 0.1, (0.16, 0.12, 0.1), tile=1.0)
    m.box(0, 0.58, -0.56, 0.3, 0.08, 0.12, (0.16, 0.12, 0.1), tile=1.0)
    m.use('metal')
    m.box(0, 0.42, -0.66, 0.16, 0.06, 0.6, (0.3, 0.31, 0.34), tile=1.0)
    # para-lama traseiro e dianteiro
    m.use('fabric')
    m.cyl(0, 0.34, -0.72, 0.4, 0.2, (0.12, 0.12, 0.14), seg=12, eixo='x')
    m.cyl(0, 0.32, 0.74, 0.36, 0.16, (0.12, 0.12, 0.14), seg=12, eixo='x')
    m.use('metal')
    m.box(0, 0.86, -0.72, 0.28, 0.05, 0.64, (0.3, 0.31, 0.34), tile=1.0)
    m.box(0, 0.82, 0.74, 0.24, 0.05, 0.52, (0.3, 0.31, 0.34), tile=1.0)
    # garfo dianteiro e mesa
    for sx in (-1, 1):
        m.box(sx * 0.12, 0.82, 0.62, 0.05, 1.0, 0.05, (0.72, 0.72, 0.75), tile=1.0)
        m.box(sx * 0.12, 1.3, 0.5, 0.05, 0.36, 0.05, (0.72, 0.72, 0.75), tile=1.0)
    m.cyl(0, 1.36, 0.43, 0.04, 0.6, (0.72, 0.72, 0.75), seg=8, eixo='x')
    for sx in (-1, 1):
        m.cyl(sx * 0.28, 1.36, 0.43, 0.05, 0.14, (0.12, 0.12, 0.14), seg=8, eixo='x')
    # farol
    m.use('metal')
    m.cyl(0, 1.12, 0.72, 0.14, 0.18, (0.74, 0.74, 0.76), seg=12, eixo='z')
    m.use('neon')
    m.cyl(0, 1.12, 0.81, 0.11, 0.03, (1.0, 0.94, 0.74), seg=12, eixo='z')
    # escapamentos
    m.use('metal')
    for sx in (-1, 1):
        m.cyl(sx * 0.22, 0.3, -0.2, 0.055, 1.05, (0.78, 0.78, 0.8), seg=10, eixo='z')
        m.cyl(sx * 0.22, 0.3, -1.25, 0.07, 0.08, (0.36, 0.36, 0.38), seg=10, eixo='z')
        m.box(sx * 0.2, 0.16, 0.18, 0.16, 0.04, 0.06, (0.3, 0.3, 0.32), tile=1.0)
    # pedaleiras e descanso
    for sx in (-1, 1):
        m.box(sx * 0.3, 0.28, 0.05, 0.14, 0.04, 0.06, (0.6, 0.6, 0.62), tile=1.0)
    m.box(0, 0.16, -0.1, 0.04, 0.3, 0.04, (0.3, 0.3, 0.32), tile=1.0)
    m.box(0, 0.02, -0.1, 0.3, 0.04, 0.04, (0.3, 0.3, 0.32), tile=1.0)
    # alforje
    m.use('fabric')
    m.box(-0.24, 0.52, -0.68, 0.16, 0.32, 0.34, (0.28, 0.2, 0.14), tile=1.0)
    m.box(0.24, 0.52, -0.68, 0.16, 0.32, 0.34, (0.28, 0.2, 0.14), tile=1.0)
    # placa
    m.use('fabric')
    m.box(0, 0.36, -1.06, 0.28, 0.16, 0.03, (0.94, 0.94, 0.88), tile=1.0)
    m.use('neon')
    m.box(0, 0.5, -0.98, 0.14, 0.07, 0.04, (1.0, 0.2, 0.15))


def carrinho_antigo(m):
    # carroca de madeira de duas rodas grandes
    m.use('wood')
    m.box(0, 0.62, 0, 0.72, 0.08, 1.3, (0.5, 0.36, 0.22), tile=1.0)
    for k in range(5):
        m.box(-0.32 + k * 0.16, 0.67, 0, 0.13, 0.03, 1.26, (0.58, 0.42, 0.26), tile=1.0)
    for sx in (-1, 1):
        m.box(sx * 0.36, 0.82, 0, 0.06, 0.36, 1.3, (0.46, 0.32, 0.2), tile=1.0)
        m.box(sx * 0.36, 1.0, 0, 0.09, 0.06, 1.36, (0.38, 0.26, 0.16), tile=1.0)
        for k in range(4):
            m.box(sx * 0.375, 0.82, -0.48 + k * 0.32, 0.035, 0.34, 0.07, (0.56, 0.4, 0.24), tile=1.0)
    m.use('wood')
    m.box(0, 0.84, 0.64, 0.72, 0.38, 0.06, (0.46, 0.32, 0.2), tile=1.0)
    m.box(0, 0.84, -0.64, 0.72, 0.38, 0.06, (0.46, 0.32, 0.2), tile=1.0)
    # rodas grandes com raios
    for sx in (-1, 1):
        m.use('wood')
        m.cyl(sx * 0.48, 0.52, -0.1, 0.52, 0.1, (0.36, 0.26, 0.16), seg=14, eixo='x')
        m.cyl(sx * 0.48, 0.52, -0.1, 0.44, 0.11, (0.42, 0.3, 0.18), seg=14, eixo='x')
        m.use('metal')
        for k in range(8):
            a = math.pi * k / 4
            m.obox(sx * 0.49, 0.52, -0.1, 'x', 0, 0, 0.0, 0.04, 0.82, 0.04, (0.42, 0.42, 0.44))
        m.use('metal')
        m.cyl(sx * 0.54, 0.52, -0.1, 0.11, 0.16, (0.34, 0.34, 0.36), seg=10, eixo='x')
    m.use('metal')
    m.cyl(0, 0.52, -0.1, 0.05, 1.12, (0.3, 0.3, 0.32), seg=8, eixo='x')
    # mastros e apoios
    m.use('wood')
    for sx in (-1, 1):
        m.box(sx * 0.3, 0.84, 0.92, 0.06, 0.06, 0.7, (0.5, 0.36, 0.22), tile=1.0)
        m.box(sx * 0.3, 0.42, 0.78, 0.07, 0.46, 0.07, (0.44, 0.3, 0.18), tile=1.0)
    m.box(0, 0.9, 1.25, 0.62, 0.06, 0.06, (0.5, 0.36, 0.22), tile=1.0)
    # carga: sacos e caixote
    m.use('fabric')
    m.esfera(-0.12, 0.84, -0.25, 0.24, 0.18, 0.3, (0.8, 0.74, 0.56), seg=9, rings=5)
    m.esfera(0.14, 0.82, 0.06, 0.2, 0.16, 0.26, (0.74, 0.68, 0.5), seg=9, rings=5)
    m.use('wood')
    m.box(0.1, 0.85, 0.4, 0.36, 0.3, 0.36, (0.52, 0.38, 0.24), tile=0.8)
    m.box(-0.16, 0.8, 0.42, 0.24, 0.22, 0.26, (0.46, 0.34, 0.2), tile=0.8)
