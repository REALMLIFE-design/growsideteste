#!/usr/bin/env python3
"""Auditor de orcamento de poligonos dos modelos 3D do projeto.

Regra (pedido do usuario):
  - modelos "vivos" (com animacao, skin/armature ou ossos): ate 12.000 triangulos
  - modelos estaticos: ate 10.000 triangulos
"""
import json
import os
import struct
import sys

LIMITE_VIVO = 12000
LIMITE_ESTATICO = 10000
RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def ler_glb(caminho):
    """Retorna (triangulos, vivo, nome) ou None se nao for GLB valido."""
    try:
        data = open(caminho, "rb").read()
        if data[:4] != b"glTF":
            return None
        clen, ctype = struct.unpack("<II", data[12:20])
        js = json.loads(data[20:20 + clen])
    except Exception:
        return None
    tris = 0
    for mesh in js.get("meshes", []):
        for prim in mesh.get("primitives", []):
            modo = prim.get("mode", 4)
            if modo != 4:
                continue
            if "indices" in prim:
                n = js["accessors"][prim["indices"]]["count"]
            else:
                n = js["accessors"][prim["attributes"]["POSITION"]]["count"]
            tris += n // 3
    vivo = bool(js.get("animations")) or bool(js.get("skins"))
    if not vivo:
        for mesh in js.get("meshes", []):
            for prim in mesh.get("primitives", []):
                if "JOINTS_0" in prim.get("attributes", {}):
                    vivo = True
    nome = os.path.basename(caminho)
    return tris, vivo, nome


def main():
    alvos = []
    for root, dirs, files in os.walk(RAIZ):
        if ".git" in root or ".godot" in root:
            continue
        for fn in files:
            if fn.lower().endswith((".glb", ".gltf")):
                alvos.append(os.path.join(root, fn))
    alvos.sort()
    total = 0
    vivos = 0
    estaticos = 0
    acima = []
    for p in alvos:
        r = ler_glb(p)
        if r is None:
            continue
        tris, vivo, nome = r
        total += 1
        if vivo:
            vivos += 1
            limite = LIMITE_VIVO
        else:
            estaticos += 1
            limite = LIMITE_ESTATICO
        if tris > limite:
            acima.append((tris, limite, vivo, os.path.relpath(p, RAIZ)))
    print(f"modelos GLB/GLTF lidos: {total}  (vivos: {vivos} | estaticos: {estaticos})")
    print(f"acima do orcamento: {len(acima)}")
    for tris, limite, vivo, rel in sorted(acima, reverse=True)[:40]:
        tipo = "VIVO" if vivo else "ESTATICO"
        print(f"  {tris:>7} tris (limite {limite}) {tipo:<8} {rel}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
