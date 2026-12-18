"""gera_nino.py — gerador procedural do Nino em 3D (Python puro + trimesh).

Referência: menino semirrealista, cabelo negro bagunçado, moletom preto com
estampa de estrela branca no peito, camiseta clara por baixo, jeans claro
rasgado nos joelhos, corrente no quadril, tênis preto com solado branco.
Pose de personagem em pé (o skate é item separado).

Orientação: Z para cima, rosto olhando para +Y. Altura ≈ 1.47 m.

Saída: saida/nino.glb e saida/nino.obj
Dependências: pip install trimesh numpy scipy shapely mapbox_earcut
"""

from pathlib import Path

import numpy as np
import trimesh
from shapely.geometry import Polygon
from trimesh.smoothing import filter_laplacian

SAIDA = Path(__file__).resolve().parent / "saida"

PELE = [214, 160, 120, 255]
MOLETOM = [38, 38, 44, 255]
CAMISETA = [235, 230, 215, 255]
JEANS = [150, 178, 208, 255]
CORRENTE = [180, 182, 188, 255]
TENIS = [32, 32, 36, 255]
SOLA = [245, 245, 245, 255]
CABELO = [28, 24, 22, 255]
ESTAMPA = [245, 245, 245, 255]


def caixa_arredondada(extensoes, subdivisoes=3, suavizacao=8):
    """Caixa de bordas arredondadas com as dimensões exatas de extensoes."""
    mesh = trimesh.creation.box(extents=extensoes)
    for _ in range(subdivisoes):
        mesh = mesh.subdivide()
    mesh = filter_laplacian(mesh, lamb=0.5, iterations=suavizacao)
    atual = mesh.extents
    mesh.apply_scale([d / a for d, a in zip(extensoes, atual)])
    return mesh


def casquete_cabelo(centro, raio, linha_base, linha_testa, frente_y, semeadura=7):
    """Casquete de cabelo: esfera com ondulação sutil (bagunçado), cortada
    na linha do cabelo e sem a área do rosto."""
    cabelo = trimesh.creation.uv_sphere(radius=raio, count=[28, 20])
    cabelo.apply_translation(centro)
    rng = np.random.default_rng(semeadura)
    vet = cabelo.vertices - np.asarray(centro, dtype=float)
    compr = np.linalg.norm(vet, axis=1, keepdims=True)
    ondulacao = rng.normal(0.0, 0.004, size=(len(cabelo.vertices), 1))
    cabelo.vertices = cabelo.vertices + vet / compr * ondulacao
    cabelo = filter_laplacian(cabelo, lamb=0.3, iterations=2, volume_constraint=False)
    vertices = cabelo.vertices
    faces = cabelo.faces
    centroides = vertices[faces].mean(axis=1)
    remove = (centroides[:, 2] < linha_base) | (
        (centroides[:, 1] > frente_y) & (centroides[:, 2] < linha_testa)
    )
    return trimesh.Trimesh(vertices=vertices, faces=faces[~remove], process=False)


def estrela(raio_externo=0.055, raio_interno=0.022, espessura=0.006):
    """Estrela de 5 pontas extrudada, no plano XZ, pontas para cima,
    extrudando em -Y (para colar no peito olhando para +Y)."""
    pontos = []
    for i in range(10):
        ang = np.pi / 2 + i * np.pi / 5
        r = raio_externo if i % 2 == 0 else raio_interno
        pontos.append((r * np.cos(ang), r * np.sin(ang)))
    mesh = trimesh.creation.extrude_polygon(Polygon(pontos), height=espessura)
    mesh.apply_transform(trimesh.transformations.rotation_matrix(np.pi / 2, [1, 0, 0]))
    return mesh


def adicionar(partes, nome, mesh, posicao, cor):
    mesh = mesh.copy()
    mesh.apply_translation(posicao)
    mesh.visual.face_colors = cor
    partes[nome] = mesh


def construir_nino():
    partes = {}

    # Tênis preto com solado branco (caixas arredondadas)
    solado = caixa_arredondada([0.115, 0.25, 0.035], suavizacao=6)
    corpo_tenis = caixa_arredondada([0.11, 0.235, 0.075], suavizacao=10)
    for lado, x in (("esq", -0.075), ("dir", 0.075)):
        adicionar(partes, f"solado_{lado}", solado, [x, 0.035, 0.0175], SOLA)
        adicionar(partes, f"tenis_{lado}", corpo_tenis, [x, 0.035, 0.0725], TENIS)

    # Jeans claro: canos, joelhos rasgados (pele aparecendo) e quadril
    cano_baixo = caixa_arredondada([0.125, 0.14, 0.35])
    cano_cima = caixa_arredondada([0.135, 0.15, 0.33])
    joelho = caixa_arredondada([0.11, 0.125, 0.07], suavizacao=10)
    for lado, x in (("esq", -0.075), ("dir", 0.075)):
        adicionar(partes, f"cano_baixo_{lado}", cano_baixo, [x, 0.0, 0.265], JEANS)
        adicionar(partes, f"joelho_{lado}", joelho, [x, 0.0, 0.455], PELE)
        adicionar(partes, f"cano_cima_{lado}", cano_cima, [x, 0.0, 0.635], JEANS)
    quadril = caixa_arredondada([0.29, 0.17, 0.16])
    adicionar(partes, "quadril", quadril, [0.0, 0.0, 0.82], JEANS)

    # Tronco: moletom preto, com cintura mais estreita que os ombros
    tronco = caixa_arredondada([0.30, 0.18, 0.32])
    z = tronco.vertices[:, 2]
    afinamento = 0.88 + 0.12 * (z - z.min()) / (z.max() - z.min())
    tronco.vertices[:, 0] *= afinamento
    tronco.vertices[:, 1] *= afinamento
    adicionar(partes, "tronco", tronco, [0.0, 0.0, 1.04], MOLETOM)
    capuz = trimesh.creation.uv_sphere(radius=0.09, count=[20, 14])
    capuz.apply_scale([1.5, 0.4, 0.65])
    adicionar(partes, "capuz", capuz, [0.0, -0.10, 1.10], MOLETOM)

    # Braços com manga do moletom (cápsulas levemente abertas) e mãos
    braco = trimesh.creation.capsule(radius=0.038, height=0.30)
    mao = trimesh.creation.uv_sphere(radius=0.037, count=[16, 12])
    for lado, sinal in (("esq", -1), ("dir", 1)):
        mang = braco.copy()
        mang.apply_transform(
            trimesh.transformations.rotation_matrix(np.radians(-10 * sinal), [0, 1, 0])
        )
        adicionar(partes, f"braco_{lado}", mang, [0.185 * sinal, 0.0, 0.975], MOLETOM)
        adicionar(partes, f"mao_{lado}", mao, [0.218 * sinal, 0.0, 0.775], PELE)

    # Pescoço curto, gola da camiseta clara por baixo e gola do moletom
    pescoco = trimesh.creation.cylinder(radius=0.038, height=0.05, sections=20)
    adicionar(partes, "pescoco", pescoco, [0.0, 0.0, 1.215], PELE)
    gola_camisa = trimesh.creation.cylinder(radius=0.047, height=0.03, sections=20)
    adicionar(partes, "gola_camisa", gola_camisa, [0.0, 0.0, 1.222], CAMISETA)
    gola_moletom = trimesh.creation.torus(
        major_radius=0.052, minor_radius=0.016, major_sections=24, minor_sections=10
    )
    adicionar(partes, "gola_moletom", gola_moletom, [0.0, 0.0, 1.19], MOLETOM)

    # Cabeça
    cabeca = trimesh.creation.uv_sphere(radius=0.105, count=[28, 20])
    cabeca.apply_scale([1.0, 0.95, 1.08])
    adicionar(partes, "cabeca", cabeca, [0.0, 0.0, 1.345], PELE)

    # Cabelo negro bagunçado, cortado na linha do cabelo
    cabelo = casquete_cabelo(
        centro=[0.0, -0.012, 1.355],
        raio=0.118,
        linha_base=1.30,
        linha_testa=1.395,
        frente_y=0.02,
    )
    adicionar(partes, "cabelo", cabelo, [0.0, 0.0, 0.0], CABELO)

    # Estampa de estrela branca no peito
    adicionar(partes, "estampa", estrela(), [0.0, 0.094, 1.07], ESTAMPA)

    # Corrente no quadril direito (elos alternados)
    for i in range(7):
        t = i / 6
        pos = [0.155 + 0.02 * t * t, 0.02 + 0.035 * t * t, 0.885 - 0.165 * t]
        elo = trimesh.creation.torus(
            major_radius=0.017, minor_radius=0.0045, major_sections=20, minor_sections=8
        )
        eixo = [1, 0, 0] if i % 2 == 0 else [0, 1, 0]
        elo.apply_transform(trimesh.transformations.rotation_matrix(np.pi / 2, eixo))
        adicionar(partes, f"elo_{i}", elo, pos, CORRENTE)

    return partes


def main():
    SAIDA.mkdir(exist_ok=True)
    partes = construir_nino()
    cena = trimesh.Scene()
    for nome, mesh in partes.items():
        cena.add_geometry(mesh, geom_name=nome)
    cena.export(SAIDA / "nino.glb")
    cena.export(SAIDA / "nino.obj")
    total_faces = sum(len(m.faces) for m in partes.values())
    print(f"Partes: {len(partes)} | Faces total: {total_faces}")
    print(f"OK: {SAIDA / 'nino.glb'}")
    print(f"OK: {SAIDA / 'nino.obj'}")


if __name__ == "__main__":
    main()
