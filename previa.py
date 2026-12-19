"""previa.py — renderiza PNGs de inspeção visual do Nino com matplotlib."""

import matplotlib

matplotlib.use("Agg")

import matplotlib.pyplot as plt
import numpy as np
from mpl_toolkits.mplot3d.art3d import Poly3DCollection

from gera_nino import SAIDA, construir_nino

partes = construir_nino()
SAIDA.mkdir(exist_ok=True)

fig = plt.figure(figsize=(16, 6), dpi=110)
views = [("frente", 8, 90), ("lado", 8, 0), ("costas", 8, -90)]

todos = np.vstack([m.vertices for m in partes.values()])
lo = todos.min(axis=0)
hi = todos.max(axis=0)
centro = (lo + hi) / 2
altura = float((hi - lo).max())

for i, (nome, elev, azim) in enumerate(views, start=1):
    ax = fig.add_subplot(1, 3, i, projection="3d")
    for mesh in partes.values():
        tris = mesh.vertices[mesh.faces]
        cores = mesh.visual.face_colors[:, :3] / 255.0
        ax.add_collection3d(Poly3DCollection(tris, facecolors=cores, edgecolors="none"))
    ax.view_init(elev=elev, azim=azim)
    ax.set_xlim(centro[0] - altura / 2, centro[0] + altura / 2)
    ax.set_ylim(centro[1] - altura / 2, centro[1] + altura / 2)
    ax.set_zlim(lo[2] - 0.02, hi[2] + 0.02)
    ax.set_box_aspect((1, 1, 1))
    ax.set_axis_off()
    ax.set_title(nome)

plt.tight_layout()
plt.savefig(SAIDA / "previa.png")
print(f"OK: {SAIDA / 'previa.png'}")
