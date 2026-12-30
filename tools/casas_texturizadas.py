#!/usr/bin/env python3
"""Gera casas, lojas e predios texturizados (PBR) do GROWSIDE.

- Texturas CC0 do Poly Haven em Textures/casas/ (tools/baixa_texturas_casas.py).
- Cada modelo sai como GLB com textura de cor + mapa de relevo (normal map).
- Casas no estilo americano: revestimento horizontal, telhado de duas aguas com
  beiral, janelas com caixilho e venezianas, porta com paineis, varanda, garagem.

Uso:
  python3 tools/casas_texturizadas.py              # refaz todos
  python3 tools/casas_texturizadas.py caminho...   # refaz so esses
"""
import io
import json
import math
import os
import struct
import sys

from PIL import Image, ImageStat

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TEXDIR = os.path.join(REPO, "Textures", "casas")

_TEX = {}


def textura(chave):
    """Carrega (uma vez) o par diffuse + normal 512px e a cor media."""
    if chave in _TEX:
        return _TEX[chave]
    dp = os.path.join(TEXDIR, chave + "_diff.jpg")
    npth = os.path.join(TEXDIR, chave + "_nor.jpg")
    db = open(dp, "rb").read()
    nb = open(npth, "rb").read()
    im = Image.open(io.BytesIO(db)).convert("RGB")
    st = ImageStat.Stat(im)
    avg = tuple(max(0.05, min(0.95, v / 255.0)) for v in st.mean)
    _TEX[chave] = {"diff": db, "nor": nb, "avg": avg}
    return _TEX[chave]


# ---------------------------------------------------------------------------
# Utilidades vetoriais e de cor
# ---------------------------------------------------------------------------
def tom(c, k):
    return tuple(max(0.0, min(1.0, v * k)) for v in c)


def mistura(a, b, t):
    return tuple(a[i] * (1.0 - t) + b[i] * t for i in range(3))


def hexc(h):
    h = h.lstrip("#")
    return tuple(int(h[i:i + 2], 16) / 255.0 for i in (0, 2, 4))


def _sub(a, b):
    return (a[0] - b[0], a[1] - b[1], a[2] - b[2])


def _cross(a, b):
    return (a[1] * b[2] - a[2] * b[1],
            a[2] * b[0] - a[0] * b[2],
            a[0] * b[1] - a[1] * b[0])


def _dot(a, b):
    return a[0] * b[0] + a[1] * b[1] + a[2] * b[2]


def _norm(a):
    ln = math.sqrt(a[0] * a[0] + a[1] * a[1] + a[2] * a[2]) or 1.0
    return (a[0] / ln, a[1] / ln, a[2] / ln)


def _tangente(p0, p1, p2, uv0, uv1, uv2, n):
    e1 = _sub(p1, p0)
    e2 = _sub(p2, p0)
    du1, dv1 = uv1[0] - uv0[0], uv1[1] - uv0[1]
    du2, dv2 = uv2[0] - uv0[0], uv2[1] - uv0[1]
    det = du1 * dv2 - du2 * dv1
    if abs(det) < 1e-12:
        up = (0.0, 1.0, 0.0) if abs(n[1]) < 0.9 else (1.0, 0.0, 0.0)
        t = _norm(_cross(up, n))
        return t, 1.0
    r = 1.0 / det
    t = ((e1[0] * dv2 - e2[0] * dv1) * r,
         (e1[1] * dv2 - e2[1] * dv1) * r,
         (e1[2] * dv2 - e2[2] * dv1) * r)
    b = ((e2[0] * du1 - e1[0] * du2) * r,
         (e2[1] * du1 - e1[1] * du2) * r,
         (e2[2] * du1 - e1[2] * du2) * r)
    d = _dot(n, t)
    t = _norm((t[0] - n[0] * d, t[1] - n[1] * d, t[2] - n[2] * d))
    w = 1.0 if _dot(_cross(n, t), b) >= 0.0 else -1.0
    return t, w


def _proj_uv(p, n, mps, swap):
    if abs(n[1]) >= 0.7:
        u, v = p[0] / mps, p[2] / mps
    elif abs(n[2]) >= abs(n[0]):
        u, v = p[0] / mps, -p[1] / mps
    else:
        u, v = p[2] / mps, -p[1] / mps
    if swap:
        u, v = v, u
    return (u, v)


# ---------------------------------------------------------------------------
# Construtor de malha multi-material com textura + relevo
# ---------------------------------------------------------------------------
class Modelo:
    def __init__(self):
        self.mats = []
        self.mat_id = {}
        self.prims = {}

    def mat(self, tex=None, tint=(1.0, 1.0, 1.0), rough=0.82, metal=0.0):
        tint = tuple(max(0.0, min(1.0, float(c))) for c in tint)
        key = (tex, tuple(round(c, 4) for c in tint), round(rough, 2), round(metal, 2))
        if key in self.mat_id:
            return self.mat_id[key]
        i = len(self.mats)
        self.mats.append({"tex": tex, "tint": tint, "rough": rough, "metal": metal})
        self.mat_id[key] = i
        return i

    def _prim(self, mi):
        if mi not in self.prims:
            self.prims[mi] = {"mat": mi, "pos": [], "nrm": [], "tan": [], "uv": [], "idx": []}
        return self.prims[mi]

    def face(self, pts, mat, mps=1.0, swap=False, uvs=None):
        n = len(pts)
        if n < 3:
            return
        nx = ny = nz = 0.0
        for i in range(n):
            p = pts[i]
            q = pts[(i + 1) % n]
            nx += (p[1] - q[1]) * (p[2] + q[2])
            ny += (p[2] - q[2]) * (p[0] + q[0])
            nz += (p[0] - q[0]) * (p[1] + q[1])
        ln = math.sqrt(nx * nx + ny * ny + nz * nz)
        if ln < 1e-12:
            ln = 1.0
        N = (nx / ln, ny / ln, nz / ln)
        if uvs is None:
            UV = [_proj_uv(p, N, mps, swap) for p in pts]
        else:
            UV = list(uvs)
        pr = self._prim(mat)
        base = len(pr["pos"])
        T, W = _tangente(pts[0], pts[1], pts[2], UV[0], UV[1], UV[2], N)
        for p, uv in zip(pts, UV):
            pr["pos"].append((p[0], p[1], p[2]))
            pr["nrm"].append(N)
            pr["tan"].append((T[0], T[1], T[2], W))
            pr["uv"].append(uv)
        for i in range(1, n - 1):
            pr["idx"].extend((base, base + i, base + i + 1))

    def box(self, x0, x1, y0, y1, z0, z1, mat, mps=1.0, swap=False, skip=()):
        if "top" not in skip:
            self.face([(x0, y1, z0), (x1, y1, z0), (x1, y1, z1), (x0, y1, z1)], mat, mps, swap)
        if "bottom" not in skip:
            self.face([(x0, y0, z1), (x1, y0, z1), (x1, y0, z0), (x0, y0, z0)], mat, mps, swap)
        if "front" not in skip:
            self.face([(x0, y0, z1), (x1, y0, z1), (x1, y1, z1), (x0, y1, z1)], mat, mps, swap)
        if "back" not in skip:
            self.face([(x1, y0, z0), (x0, y0, z0), (x0, y1, z0), (x1, y1, z0)], mat, mps, swap)
        if "right" not in skip:
            self.face([(x1, y0, z1), (x1, y0, z0), (x1, y1, z0), (x1, y1, z1)], mat, mps, swap)
        if "left" not in skip:
            self.face([(x0, y0, z0), (x0, y0, z1), (x0, y1, z1), (x0, y1, z0)], mat, mps, swap)

    def cyl(self, cx, cy, cz, r, h, mat, seg=24, axis="y", r_top=None, mps=1.0):
        seg = max(seg, 24)
        r_top = r if r_top is None else r_top
        a0, a1 = cy - h / 2.0, cy + h / 2.0
        pts = [(math.cos(2 * math.pi * i / seg), math.sin(2 * math.pi * i / seg)) for i in range(seg)]

        def P(rad, a):
            if axis == "y":
                return (cx + a[0] * rad, p_y, cz + a[1] * rad)
            if axis == "x":
                return (p_x, cy + a[0] * rad, cz + a[1] * rad)
            return (cx + a[0] * rad, cy + a[1] * rad, p_z)

        p_y = p_x = p_z = 0.0
        for i in range(seg):
            a = pts[i]
            b = pts[(i + 1) % seg]
            u0 = i / seg * (2 * math.pi * r) / mps
            u1 = (i + 1) / seg * (2 * math.pi * r) / mps
            v0, v1 = -a0 / mps, -a1 / mps
            p_y = a0
            p_x = a0
            p_z = a0
            q0 = P(r, a)
            q1 = P(r, b)
            p_y = a1
            p_x = a1
            p_z = a1
            q2 = P(r_top, b)
            q3 = P(r_top, a)
            base_p = [(q0, (u0, v0)), (q1, (u1, v0)), (q2, (u1, v1)), (q3, (u0, v1))]
            pts4 = [p for p, _ in base_p]
            uvs4 = [uv for _, uv in base_p]
            self.face(pts4, mat, mps, False, uvs4)
        # tampas
        for t, rr, yy in ((0, r, a0), (1, r_top, a1)):
            if rr <= 0:
                continue
            ring = [P(rr, a) for a in pts]
            self.face(ring, mat, mps)

    def sphere(self, cx, cy, cz, r, mat, seg=16, rings=5):
        seg = max(seg, 16)
        rings = max(rings, 8)
        for ri in range(rings):
            t0 = math.pi * ri / rings
            t1 = math.pi * (ri + 1) / rings
            for si in range(seg):
                p0 = 2 * math.pi * si / seg
                p1 = 2 * math.pi * (si + 1) / seg

                def pt(t, p):
                    return (cx + r * math.sin(t) * math.cos(p),
                            cy + r * math.cos(t),
                            cz + r * math.sin(t) * math.sin(p))
                a, b = pt(t0, p0), pt(t0, p1)
                c, d = pt(t1, p1), pt(t1, p0)
                if ri == 0:
                    self.face([a, c, d], mat)
                elif ri == rings - 1:
                    self.face([a, b, d], mat)
                else:
                    self.face([a, b, c, d], mat)

    def salvar(self, path, nome):
        bin_ = bytearray()
        bvs = []
        accs = []

        def add_view(data, target=None):
            while len(bin_) % 4:
                bin_.append(0)
            off = len(bin_)
            bin_.extend(data)
            bv = {"buffer": 0, "byteOffset": off, "byteLength": len(data)}
            if target:
                bv["target"] = target
            bvs.append(bv)
            return len(bvs) - 1

        def add_acc(data, ctype, count, typ, target=None, mn=None, mx=None):
            bv = add_view(data, target)
            acc = {"bufferView": bv, "componentType": ctype, "count": count, "type": typ}
            if mn is not None:
                acc["min"] = mn
                acc["max"] = mx
            accs.append(acc)
            return len(accs) - 1

        mats_json = []
        prims_json = []
        tex_idx = {}
        images = []
        textures = []
        for mi in sorted(self.prims.keys()):
            pr = self.prims[mi]
            m = self.mats[mi]
            mat_json = {"name": "%s_%d" % (nome, mi), "doubleSided": True,
                        "pbrMetallicRoughness": {"metallicFactor": m["metal"],
                                                 "roughnessFactor": m["rough"]}}
            if m["tex"]:
                t = textura(m["tex"])
                if m["tex"] not in tex_idx:
                    di = add_view(t["diff"])
                    ni = add_view(t["nor"])
                    images.append({"bufferView": di, "mimeType": "image/jpeg", "name": m["tex"] + "_diff"})
                    images.append({"bufferView": ni, "mimeType": "image/jpeg", "name": m["tex"] + "_nor"})
                    textures.append({"source": len(images) - 2, "sampler": 0})
                    textures.append({"source": len(images) - 1, "sampler": 0})
                    tex_idx[m["tex"]] = (len(textures) - 2, len(textures) - 1)
                ti, ni = tex_idx[m["tex"]]
                avg = t["avg"]
                mat_json["pbrMetallicRoughness"]["baseColorFactor"] = [
                    max(0.0, min(1.0, m["tint"][k] / avg[k])) for k in range(3)] + [1.0]
                mat_json["pbrMetallicRoughness"]["baseColorTexture"] = {"index": ti}
                mat_json["normalTexture"] = {"index": ni, "scale": 1.0}
            else:
                mat_json["pbrMetallicRoughness"]["baseColorFactor"] = list(m["tint"]) + [1.0]
            mats_json.append(mat_json)

            pos = pr["pos"]
            nv = len(pos)
            nrm = pr["nrm"]
            tan = pr["tan"]
            uv = pr["uv"]
            idx = pr["idx"]
            mn = [min(p[k] for p in pos) for k in range(3)]
            mx = [max(p[k] for p in pos) for k in range(3)]
            a_pos = add_acc(b"".join(struct.pack("<fff", *p) for p in pos), 5126, nv, "VEC3", 34962, mn, mx)
            a_nrm = add_acc(b"".join(struct.pack("<fff", *p) for p in nrm), 5126, nv, "VEC3", 34962)
            a_tan = add_acc(b"".join(struct.pack("<ffff", *p) for p in tan), 5126, nv, "VEC4", 34962)
            a_uv = add_acc(b"".join(struct.pack("<ff", *p) for p in uv), 5126, nv, "VEC2", 34962)
            if nv < 65536:
                a_idx = add_acc(b"".join(struct.pack("<H", i) for i in idx), 5123, len(idx), "SCALAR", 34963)
            else:
                a_idx = add_acc(b"".join(struct.pack("<I", i) for i in idx), 5125, len(idx), "SCALAR", 34963)
            prims_json.append({
                "attributes": {"POSITION": a_pos, "NORMAL": a_nrm, "TANGENT": a_tan, "TEXCOORD_0": a_uv},
                "indices": a_idx, "material": len(mats_json) - 1})

        while len(bin_) % 4:
            bin_.append(0)
        g = {
            "asset": {"version": "2.0", "generator": "growside-casas-texturizadas"},
            "scene": 0,
            "scenes": [{"nodes": [0]}],
            "nodes": [{"mesh": 0, "name": nome}],
            "meshes": [{"name": nome, "primitives": prims_json}],
            "materials": mats_json,
            "accessors": accs,
            "bufferViews": bvs,
            "buffers": [{"byteLength": len(bin_)}],
        }
        if images:
            g["images"] = images
            g["textures"] = textures
            g["samplers"] = [{"magFilter": 9729, "minFilter": 9987, "wrapS": 10497, "wrapT": 10497}]
        js = json.dumps(g, separators=(",", ":")).encode("utf-8")
        js += b" " * ((4 - len(js) % 4) % 4)
        blob = b"glTF" + struct.pack("<II", 2, 12 + 8 + len(js) + 8 + len(bin_))
        blob += struct.pack("<II", len(js), 0x4E4F534A) + js
        blob += struct.pack("<II", len(bin_), 0x004E4942) + bytes(bin_)
        os.makedirs(os.path.dirname(path), exist_ok=True)
        with open(path, "wb") as f:
            f.write(blob)


# ---------------------------------------------------------------------------
# Pecas de parede: janela, porta, porta de garagem, varanda
# ---------------------------------------------------------------------------
def _wp(side, w, d, a, y, out):
    if side == "front":
        return (a, y, d / 2.0 + out)
    if side == "back":
        return (a, y, -d / 2.0 - out)
    if side == "right":
        return (w / 2.0 + out, y, a)
    return (-w / 2.0 - out, y, a)


def wbox(M, side, w, d, a, y, out, aw, yh, dd, mat, mps=1.0, swap=False, skip=()):
    if side in ("front", "back"):
        cx, cz = a, (d / 2.0 + out) * (1 if side == "front" else -1)
        sx, sz = aw, dd
    else:
        cx, cz = (w / 2.0 + out) * (1 if side == "right" else -1), a
        sx, sz = dd, aw
    M.box(cx - sx / 2.0, cx + sx / 2.0, y - yh / 2.0, y + yh / 2.0,
          cz - sz / 2.0, cz + sz / 2.0, mat, mps=mps, swap=swap, skip=skip)


def janela(M, side, w, d, a, y, ww, wh, trim, glass, shutter=None, shutter_dk=None,
           muntins=True, boards_mat=None, base_out=0.0):
    t = max(0.045, ww * 0.13)
    ow = 0.035
    th = 0.06
    for s in (-1, 1):
        wbox(M, side, w, d, a + s * (ww / 2.0 + t / 2.0), y, base_out + ow, t, wh + 2 * t, th, trim)
    wbox(M, side, w, d, a, y + wh / 2.0 + t / 2.0, base_out + ow, ww + 2 * t, t, th, trim)
    wbox(M, side, w, d, a, y - wh / 2.0 - t / 2.0, base_out + ow, ww + 2 * t, t, th, trim)
    wbox(M, side, w, d, a, y - wh / 2.0 - t - 0.02, base_out + 0.075, ww + 2 * t + 0.14, 0.045, 0.13, trim)
    wbox(M, side, w, d, a, y, base_out + 0.012, ww, wh, 0.03, glass)
    if boards_mat is not None:
        for k in (-0.3, 0.05, 0.34):
            wbox(M, side, w, d, a, y + k * wh, base_out + 0.055, ww * 1.03, wh * 0.17, 0.028, boards_mat, mps=0.5)
    elif muntins:
        mt = 0.024
        wbox(M, side, w, d, a, y, base_out + 0.048, mt, wh, 0.026, trim)
        wbox(M, side, w, d, a, y, base_out + 0.048, ww, mt, 0.026, trim)
    if shutter is not None:
        sw = ww * 0.40
        for s in (-1, 1):
            cx = a + s * (ww / 2.0 + t + sw / 2.0 + 0.012)
            wbox(M, side, w, d, cx, y, base_out + 0.03, sw, wh + 0.04, 0.035, shutter)
            for k in range(5):
                yy = y - wh / 2.0 + (k + 0.5) * wh / 5.0
                wbox(M, side, w, d, cx, yy, base_out + 0.055, sw * 0.72, wh * 0.045, 0.018, shutter_dk)


def porta(M, side, w, d, a, y0, dw, dh, door_m, door_pn, trim, knob, out_base=0.0,
          garagem=False, glass=None):
    y = y0 + dh / 2.0
    t = max(0.05, dw * 0.16)
    ow = 0.04
    th = 0.07
    for s in (-1, 1):
        wbox(M, side, w, d, a + s * (dw / 2.0 + t / 2.0), y, out_base + ow, t, dh + 2 * t, th, trim)
    wbox(M, side, w, d, a, y0 + dh + t / 2.0, out_base + ow, dw + 2 * t, t, th, trim)
    wbox(M, side, w, d, a, y0 - 0.025, out_base + 0.075, dw + 2 * t + 0.1, 0.05, 0.17, trim)
    o = out_base + 0.025
    p0 = _wp(side, w, d, a - dw / 2.0, y0, o)
    p1 = _wp(side, w, d, a + dw / 2.0, y0, o)
    p2 = _wp(side, w, d, a + dw / 2.0, y0 + dh, o)
    p3 = _wp(side, w, d, a - dw / 2.0, y0 + dh, o)
    M.face([p0, p1, p2, p3], door_m, uvs=[(0, 1), (1, 1), (1, 0), (0, 0)])
    if garagem:
        for k in (0.2, 0.4, 0.6, 0.8):
            wbox(M, side, w, d, a, y0 + dh * k, out_base + 0.05, dw * 0.94, 0.022, 0.026, door_pn)
        wbox(M, side, w, d, a, y0 + dh * 0.12, out_base + 0.055, dw * 0.16, 0.03, 0.03, knob)
    elif glass is not None:
        # metade superior de vidro (porta de loja)
        wbox(M, side, w, d, a, y0 + dh * 0.68, out_base + 0.052, dw * 0.62, dh * 0.44, 0.024, glass)
        for s in (-1, 0, 1):
            wbox(M, side, w, d, a + s * dw * 0.31, y0 + dh * 0.68, out_base + 0.064, 0.02, dh * 0.44, 0.02, trim)
        wbox(M, side, w, d, a, y0 + dh * 0.68, out_base + 0.064, dw * 0.62, 0.02, 0.02, trim)
    else:
        # 4 paineis em relevo
        for sx in (-1, 1):
            for yy, hh in ((0.72, 0.30), (0.30, 0.34)):
                wbox(M, side, w, d, a + sx * dw * 0.22, y0 + dh * yy, out_base + 0.04,
                     dw * 0.30, dh * hh, 0.016, door_pn)
    ks = _wp(side, w, d, a + dw * 0.36, y0 + dh * 0.46, out_base + 0.065)
    M.sphere(ks[0], ks[1], ks[2], 0.028, knob, 8, 4)


def faixa(M, a, b, largura, mat, eixo="z", mps=0.8):
    """Faixa fina (diagonal) entre dois pontos, num plano perpendicular a 'eixo'."""
    if eixo == "z":
        dx, dy = b[0] - a[0], b[1] - a[1]
    else:
        dx, dy = b[2] - a[2], b[1] - a[1]
    ln = math.hypot(dx, dy) or 1.0
    px, py = -dy / ln * largura / 2.0, dx / ln * largura / 2.0
    if eixo == "z":
        pts = [(a[0] - px, a[1] - py, a[2]), (b[0] - px, b[1] - py, b[2]),
               (b[0] + px, b[1] + py, b[2]), (a[0] + px, a[1] + py, a[2])]
    else:
        pts = [(a[0], a[1] - py, a[2] - px), (b[0], b[1] - py, b[2] - px),
               (b[0], b[1] + py, b[2] + px), (a[0], a[1] + py, a[2] + px)]
    M.face(pts, mat, mps=mps)


# ---------------------------------------------------------------------------
# Varanda, telhado, agua-furtada e casa
# ---------------------------------------------------------------------------
def varanda(M, w, d, base_h, ptop, pw, pd, door_x, sw, trim, trim_dk, roof_m, conc, deck_m, warm):
    deck_y = base_h + 0.10
    # piso e testa da varanda
    M.box(-pw / 2.0, pw / 2.0, base_h, deck_y, d / 2.0, d / 2.0 + pd, deck_m, mps=0.9)
    M.box(-pw / 2.0, pw / 2.0, base_h - 0.02, deck_y + 0.01, d / 2.0 + pd - 0.02, d / 2.0 + pd + 0.03, trim_dk, mps=0.8)
    # degraus
    M.box(door_x - sw / 2.0, door_x + sw / 2.0, 0, base_h + 0.05, d / 2.0 + pd, d / 2.0 + pd + 0.20, conc, mps=1.0)
    M.box(door_x - sw / 2.0 - 0.04, door_x + sw / 2.0 + 0.04, 0, 0.06, d / 2.0 + pd + 0.20, d / 2.0 + pd + 0.42, conc, mps=1.0)
    # postes
    xs = [-pw / 2.0 + 0.075, pw / 2.0 - 0.075]
    if pw >= 1.85:
        for sx in (-1, 1):
            x = door_x + sx * (sw / 2.0 + 0.26)
            if -pw / 2.0 + 0.18 < x < pw / 2.0 - 0.18 and all(abs(x - q) > 0.22 for q in xs):
                xs.append(x)
    xs.sort()
    pz = d / 2.0 + pd - 0.075
    for x in xs:
        M.box(x - 0.04, x + 0.04, deck_y, ptop - 0.10, pz - 0.04, pz + 0.04, trim, mps=0.8)
        M.box(x - 0.06, x + 0.06, deck_y, deck_y + 0.16, pz - 0.06, pz + 0.06, trim_dk, mps=0.8)
        M.box(x - 0.058, x + 0.058, ptop - 0.16, ptop - 0.10, pz - 0.058, pz + 0.058, trim_dk, mps=0.8)
    # guarda-corpo entre postes, com vao para a escada
    gap0, gap1 = door_x - sw / 2.0 - 0.03, door_x + sw / 2.0 + 0.03
    for i in range(len(xs) - 1):
        a, b = xs[i], xs[i + 1]
        if a < gap1 and b > gap0:
            continue
        M.box(a, b, deck_y + 0.34, deck_y + 0.39, pz - 0.026, pz + 0.026, trim, mps=0.8)
        M.box(a, b, deck_y + 0.08, deck_y + 0.12, pz - 0.02, pz + 0.02, trim, mps=0.8)
        nb = max(1, int((b - a) / 0.085))
        for k in range(nb):
            x = a + (k + 0.5) * (b - a) / nb
            M.box(x - 0.012, x + 0.012, deck_y + 0.12, deck_y + 0.34, pz - 0.012, pz + 0.012, trim_dk, mps=0.8)
    # telhado da varanda (agua para a frente)
    zr = d / 2.0 + pd + 0.16
    yr = ptop - 0.15
    x0, x1 = -pw / 2.0 - 0.10, pw / 2.0 + 0.10
    M.face([(x0, ptop, d / 2.0), (x1, ptop, d / 2.0), (x1, yr, zr), (x0, yr, zr)], roof_m, mps=1.0)
    M.face([(x0, ptop - 0.06, d / 2.0), (x0, yr - 0.06, zr), (x1, yr - 0.06, zr), (x1, ptop - 0.06, d / 2.0)], trim, mps=0.8)
    M.box(x0, x1, yr - 0.10, yr + 0.005, zr - 0.02, zr + 0.03, trim, mps=0.8)
    for sx in (-1, 1):
        xx = sx * (pw / 2.0 + 0.10)
        M.face([(xx, yr - 0.06, d / 2.0), (xx, yr, d / 2.0), (xx, yr, zr), (xx, yr - 0.06, zr)], trim, mps=0.8)


def telhado(M, w, d, h, rise, ov, axis, wall_m, roof_m, roof_dk, trim, trim_dk,
            wall_mps, wall_swap, brick_m, conc, chimney=False, chimney_u=0.30, vent=True):
    U, V = (w, d) if axis == "x" else (d, w)

    def P(u, y, v):
        if axis == "x":
            return (u, y, v)
        return (v, y, u)

    half = V / 2.0
    slope = rise / half
    eave_y = h - slope * ov
    ridge_y = h + rise
    u0, u1 = -U / 2.0 - ov, U / 2.0 + ov
    th = 0.07
    for s in (1, -1):
        ve = s * (half + ov)
        e0 = P(u0, eave_y, ve)
        e1 = P(u1, eave_y, ve)
        r0 = P(u0, ridge_y, 0.0)
        r1 = P(u1, ridge_y, 0.0)
        n = _norm(_cross(_sub(e1, e0), _sub(r1, e1)))
        if n[1] < 0:
            n = (-n[0], -n[1], -n[2])
        M.face([e0, e1, r1, r0], roof_m, mps=1.0)
        off = tuple(-n[i] * th for i in range(3))
        bot = [tuple(p[i] + off[i] for i in range(3)) for p in (e0, r0, r1, e1)]
        M.face(bot, trim, mps=0.8)
        # tabua do beiral e calha
        ve2 = ve + s * 0.025
        M.face([P(u0, eave_y - th, ve2), P(u1, eave_y - th, ve2),
                P(u1, eave_y + 0.01, ve2), P(u0, eave_y + 0.01, ve2)], trim, mps=0.8)
        eb = ve + s * 0.07
        if axis == "x":
            M.box(u0, u1, eave_y - th - 0.055, eave_y - th + 0.01, eb - 0.045, eb + 0.045, trim_dk, mps=0.8)
        else:
            M.box(eb - 0.045, eb + 0.045, eave_y - th - 0.055, eave_y - th + 0.01, u0, u1, trim_dk, mps=0.8)
    # oitoes (paredes triangulares), tabuas e respiro
    for sx in (-1, 1):
        uu = sx * (U / 2.0)
        tri = [P(uu, h, -V / 2.0), P(uu, h, V / 2.0), P(uu, h + rise, 0.0)]
        M.face(tri, wall_m, mps=wall_mps, swap=wall_swap)
        uo = sx * (U / 2.0 + ov + 0.015)
        for s in (1, -1):
            ve = s * (half + ov)
            M.face([P(uo, eave_y + 0.015, ve + s * 0.02), P(uo, ridge_y + 0.015, 0.0),
                    P(uo, ridge_y - 0.08, 0.0), P(uo, eave_y - 0.08, ve + s * 0.02)], trim, mps=0.8)
        if vent:
            c = P(sx * (U / 2.0 + 0.012), h + rise * 0.36, 0.0)
            if axis == "x":
                M.box(c[0] - 0.015, c[0] + 0.015, c[1] - 0.09, c[1] + 0.09, c[2] - 0.13, c[2] + 0.13, trim, mps=0.8)
                for k in range(3):
                    yy = c[1] - 0.05 + k * 0.05
                    M.box(c[0] + sx * 0.012, c[0] + sx * 0.03, yy - 0.012, yy + 0.012, c[2] - 0.09, c[2] + 0.09, trim_dk, mps=0.8)
            else:
                M.box(c[0] - 0.13, c[0] + 0.13, c[1] - 0.09, c[1] + 0.09, c[2] - 0.015, c[2] + 0.015, trim, mps=0.8)
                for k in range(3):
                    yy = c[1] - 0.05 + k * 0.05
                    M.box(c[0] - 0.09, c[0] + 0.09, yy - 0.012, yy + 0.012, c[2] + sx * 0.012, c[2] + sx * 0.03, trim_dk, mps=0.8)
    # cumeeira
    if axis == "x":
        M.box(u0, u1, ridge_y - 0.02, ridge_y + 0.05, -0.085, 0.085, roof_dk, mps=0.8)
    else:
        M.box(-0.085, 0.085, ridge_y - 0.02, ridge_y + 0.05, u0, u1, roof_dk, mps=0.8)
    # calhas descidas nos cantos da frente
    for sx in (-1, 1):
        x = sx * (w / 2.0 - 0.10)
        M.box(x - 0.028, x + 0.028, 0.06, eave_y - th - 0.06, d / 2.0 + 0.035, d / 2.0 + 0.09, trim_dk, mps=0.8)
    # chamine de tijolo
    if chimney:
        if axis == "x":
            cx, cz = chimney_u * w, -0.22 * d
        else:
            cx, cz = -0.22 * w, chimney_u * d
        yb = h + rise * 0.18
        yt = ridge_y + 0.30
        M.box(cx - 0.13, cx + 0.13, yb, yt, cz - 0.13, cz + 0.13, brick_m, mps=0.7)
        M.box(cx - 0.17, cx + 0.17, yt, yt + 0.06, cz - 0.17, cz + 0.17, conc, mps=1.0)
        M.box(cx - 0.065, cx + 0.065, yt + 0.06, yt + 0.12, cz - 0.065, cz + 0.065, trim_dk, mps=0.8)


def _dormer(M, cx, h, rise, d, w, wall_m, wall_mps, wall_swap, roof_m, roof_dk, trim, glass,
            shutter_m, shutter_dk, ww, wh):
    dw_ = max(0.34, w * 0.30)
    zf = d * 0.16
    y0 = h + rise * 0.26
    dh_ = rise * 0.50
    y1 = y0 + dh_
    yg = y1 + dh_ * 0.55
    M.box(cx - dw_ / 2.0, cx + dw_ / 2.0, y0, y1, zf, zf + 0.34, wall_m, mps=wall_mps, swap=wall_swap, skip=("top", "bottom", "back"))
    M.face([(cx - dw_ / 2.0, y1, zf), (cx + dw_ / 2.0, y1, zf), (cx, yg, zf)], wall_m, mps=wall_mps, swap=wall_swap)
    ov = 0.05
    z0, z1 = zf - ov, zf + 0.34
    for sx in (-1, 1):
        xe = cx + sx * (dw_ / 2.0 + ov)
        M.face([(xe, y1, z0), (cx, yg, z0), (cx, yg, z1), (xe, y1, z1)], roof_m, mps=1.0)
        faixa(M, (xe, y1 + 0.01, z0 - 0.005), (cx, yg + 0.01, z0 - 0.005), 0.05, trim)
    M.box(cx - 0.045, cx + 0.045, yg - 0.02, yg + 0.035, z0, z1, roof_dk, mps=0.8)
    janela(M, "front", w, d, cx, y0 + dh_ * 0.46, ww * 0.82, wh * 0.80, trim, glass, shutter_m, shutter_dk,
           base_out=zf - d / 2.0)


def casa(M, w=2.4, h=2.0, d=2.0, floors=1, ridge="x", porch="front", porch_w=0.86, porch_d=0.62,
         garage=False, chimney=False, dormer=False, base=True, wall="siding", wall_col=(0.90, 0.88, 0.82),
         roof_tex="roof", roof_col=(0.30, 0.31, 0.33), trim_col=(0.94, 0.93, 0.89),
         door_col=(0.48, 0.17, 0.13), shutter_col=(0.13, 0.17, 0.23), shutter=True, bushes=True,
         abandoned=False, barn=False, roof_rise=0.42, door_x=None, chimney_u=0.30, dormer_x=0.0, ov=0.16):
    wall_mps = {"siding": 1.0, "wood": 1.0, "stucco": 1.15, "brick": 0.9}.get(wall, 1.0)
    wall_swap = (wall == "siding")
    wall_m = M.mat(None, wall_col, 0.82)
    trim = M.mat(None, trim_col, 0.55)
    trim_dk = M.mat(None, tom(trim_col, 0.78), 0.6)
    roof_m = M.mat(None, roof_col, 0.92)
    roof_dk = M.mat(None, tom((0.42, 0.22, 0.16) if roof_tex == "tile" else roof_col, 0.68), 0.9)
    brick_m = M.mat(None, (1.0, 1.0, 1.0), 0.88)
    conc = M.mat(None, (0.82, 0.80, 0.76), 0.94)
    glass = M.mat(None, (0.22, 0.34, 0.44), 0.15, 0.35)
    door_m = M.mat(None, door_col, 0.65)
    door_pn = M.mat(None, tom(door_col, 0.82), 0.62)
    garage_m = M.mat(None, (0.86, 0.84, 0.80), 0.7)
    shutter_m = M.mat(None, shutter_col, 0.7) if shutter else None
    shutter_dk = M.mat(None, tom(shutter_col, 0.72), 0.7) if shutter else None
    wood_dk = M.mat(None, (0.36, 0.28, 0.20), 0.9)
    brass = M.mat(None, (0.78, 0.62, 0.30), 0.35, 0.7)
    bush_a = M.mat(None, (0.22, 0.42, 0.22), 0.95)
    bush_b = M.mat(None, (0.28, 0.50, 0.26), 0.95)
    warm = M.mat(None, (0.95, 0.85, 0.50), 0.4)
    nboard = wood_dk if abandoned else None

    base_h = 0.16 if base else 0.05
    usable = h - base_h
    floor_h = usable / max(1, floors)
    M.box(-w / 2.0 - 0.03, w / 2.0 + 0.03, 0, base_h, -d / 2.0 - 0.03, d / 2.0 + 0.03, conc, mps=1.2)
    M.box(-w / 2.0, w / 2.0, base_h, h, -d / 2.0, d / 2.0, wall_m, mps=wall_mps, swap=wall_swap, skip=("top", "bottom"))

    ww = max(0.26, min(0.46, w * 0.17))
    dw = max(0.26, min(0.42, w * 0.145))
    if floors >= 2:
        dh = floor_h * 0.70
        wh = floor_h * 0.40
    else:
        dh = usable * 0.56
        wh = usable * 0.26

    if floors >= 2:
        ptop = base_h + floor_h * 0.94 + (0.12 if porch and not garage else 0.0)
    elif porch and not garage and not barn:
        ptop = base_h + 0.10 + dh + 0.26
    else:
        ptop = 0.0
    y_door0 = base_h + (0.10 if (porch and not garage and not barn) else 0.0)

    if floors >= 2:
        door_x = 0.0 if door_x is None else door_x
        gf_wins = [x for x in (-w * 0.29, w * 0.29) if abs(x - door_x) > dw / 2.0 + ww * 0.78 + 0.08]
        up_wins = [-w * 0.29, 0.0, w * 0.29] if w >= 2.0 else [-w * 0.24, w * 0.24]
    elif garage or barn:
        door_x = door_x or 0.0
        gf_wins = []
        up_wins = []
    else:
        door_x = -w * 0.17 if door_x is None else door_x
        wx = w * 0.21
        gf_wins = [wx] if abs(wx - door_x) > dw / 2.0 + ww * 0.80 + 0.06 else []
        up_wins = []

    # porta da frente
    if not garage and not barn:
        porta(M, "front", w, d, door_x, y_door0, dw, dh, door_m, door_pn, trim, brass)
        lx = door_x - dw / 2.0 - 0.16
        if lx > -w / 2.0 + 0.08:
            wbox(M, "front", w, d, lx, y_door0 + dh * 0.86, 0.045, 0.07, 0.12, 0.055, trim_dk)
            wbox(M, "front", w, d, lx, y_door0 + dh * 0.86, 0.075, 0.045, 0.075, 0.02, warm)
        if not porch:
            M.box(door_x - dw / 2.0 - 0.14, door_x + dw / 2.0 + 0.14, 0, base_h, d / 2.0, d / 2.0 + 0.26, conc, mps=1.0)
            if base_h > 0.12:
                M.box(door_x - dw / 2.0 - 0.20, door_x + dw / 2.0 + 0.20, 0, base_h * 0.5, d / 2.0 + 0.26, d / 2.0 + 0.44, conc, mps=1.0)

    # garagem e pista
    if garage:
        gw = w * 0.46
        gh = usable * 0.52
        gx = -w * 0.22
        porta(M, "front", w, d, gx, base_h, gw, gh, garage_m, door_pn, trim, brass, garagem=True)
        M.box(gx - gw / 2.0 - 0.10, gx + gw / 2.0 + 0.10, 0, 0.05, d / 2.0, d / 2.0 + 0.75, conc, mps=1.0)
        dxg = w * 0.30
        dwg = w * 0.13
        dhg = usable * 0.52
        porta(M, "front", w, d, dxg, base_h, dwg, dhg, door_m, door_pn, trim, brass)
        M.box(dxg - dwg / 2.0 - 0.12, dxg + dwg / 2.0 + 0.12, 0, base_h, d / 2.0, d / 2.0 + 0.24, conc, mps=1.0)
        lx = dxg + dwg / 2.0 + 0.16
        if lx < w / 2.0 - 0.06:
            wbox(M, "front", w, d, lx, base_h + dhg * 0.9, 0.045, 0.07, 0.12, 0.055, trim_dk)
            wbox(M, "front", w, d, lx, base_h + dhg * 0.9, 0.075, 0.045, 0.075, 0.02, warm)

    # celeiro: portao duplo com X branco e portinhola do feno
    if barn:
        bw = w * 0.42
        bh = usable * 0.64
        madeira = M.mat(None, (0.64, 0.28, 0.23), 0.85)
        porta(M, "front", w, d, 0.0, base_h, bw, bh, madeira, door_pn, trim, brass, garagem=True)
        zo = d / 2.0 + 0.075
        faixa(M, (-bw * 0.46, base_h + 0.06, zo), (bw * 0.46, base_h + bh - 0.06, zo), 0.055, trim)
        faixa(M, (-bw * 0.46, base_h + bh - 0.06, zo), (bw * 0.46, base_h + 0.06, zo), 0.055, trim)
        M.box(-0.022, 0.022, base_h + 0.04, base_h + bh - 0.04, zo - 0.006, zo + 0.02, trim_dk, mps=0.8)
        if ridge == "z":
            rise_b = h * roof_rise
            yl = h + rise_b * 0.44
            porta(M, "front", w, d, 0.0, yl - 0.16, 0.24, 0.34, madeira, door_pn, trim, brass, garagem=True)

    # janelas da frente
    y_w1 = base_h + (floor_h * 0.56 if floors >= 2 else usable * 0.50)
    for x in gf_wins:
        janela(M, "front", w, d, x, y_w1, ww, wh, trim, glass, shutter_m, shutter_dk, boards_mat=nboard)
    if floors >= 2:
        y_w2 = base_h + floor_h * 1.52
        for x in up_wins:
            janela(M, "front", w, d, x, y_w2, ww, wh, trim, glass, shutter_m, shutter_dk, boards_mat=nboard)
    # janelas laterais e dos fundos
    for side in ("left", "right"):
        janela(M, side, w, d, 0.0, y_w1, ww, wh, trim, glass, shutter_m, shutter_dk, boards_mat=nboard)
        if floors >= 2:
            janela(M, side, w, d, 0.0, y_w2, ww, wh, trim, glass, shutter_m, shutter_dk, boards_mat=nboard)
    janela(M, "back", w, d, 0.0, y_w1, ww, wh, trim, glass, None, None, boards_mat=nboard)
    if floors >= 2:
        janela(M, "back", w, d, 0.0, y_w2, ww, wh, trim, glass, None, None, boards_mat=nboard)

    # varanda
    if porch and not garage and not barn:
        pw = min(w * porch_w, w - 0.04)
        varanda(M, w, d, base_h, ptop, pw, porch_d, door_x, dw + 0.26, trim, trim_dk, roof_m, conc,
                M.mat(None, (0.62, 0.48, 0.34), 0.86), warm)

    # telhado
    rise = h * roof_rise
    if ridge == "flat":
        M.box(-w / 2.0 - 0.07, w / 2.0 + 0.07, h - 0.14, h - 0.04, -d / 2.0 - 0.07, d / 2.0 + 0.07, trim, mps=0.8)
        M.box(-w / 2.0 - 0.12, w / 2.0 + 0.12, h - 0.04, h + 0.06, -d / 2.0 - 0.12, d / 2.0 + 0.12, trim, mps=0.8)
        n = max(3, int(w / 0.16))
        for i in range(n):
            x = -w / 2.0 + (i + 0.5) * w / n
            M.box(x - 0.035, x + 0.035, h - 0.21, h - 0.14, d / 2.0 + 0.07, d / 2.0 + 0.115, trim_dk, mps=0.8)
        M.box(-w / 2.0 + 0.03, w / 2.0 - 0.03, h + 0.06, h + 0.10, -d / 2.0 + 0.03, d / 2.0 - 0.03,
              M.mat(None, (0.26, 0.27, 0.29), 0.9), mps=1.0)
        M.box(w * 0.18, w * 0.18 + 0.32, h + 0.10, h + 0.30, -d * 0.3, -d * 0.3 + 0.26,
              M.mat(None, (0.72, 0.74, 0.76), 0.6, 0.3), mps=0.5)
    else:
        telhado(M, w, d, h, rise, ov, ridge, wall_m, roof_m, roof_dk, trim, trim_dk,
                wall_mps, wall_swap, brick_m, conc, chimney=chimney, chimney_u=chimney_u)
        if dormer and ridge == "x":
            _dormer(M, dormer_x * w, h, rise, d, w, wall_m, wall_mps, wall_swap, roof_m, roof_dk, trim, glass,
                    shutter_m, shutter_dk, ww, wh)

    # arbustos na frente
    if bushes and not porch and not garage:
        zz = d / 2.0 + 0.17
        for sx, r, bm in ((-1, 0.14, bush_a), (1, 0.11, bush_b)):
            bx = sx * (w / 2.0 - 0.14)
            M.sphere(bx, base_h + r * 0.8, zz, r, bm, 8, 4)
            M.sphere(bx + sx * 0.05, base_h + r * 0.7, zz + 0.07, r * 0.68, bush_b, 7, 4)


# ---------------------------------------------------------------------------
# Loja / sobrado comercial (estilo rua principal americana)
# ---------------------------------------------------------------------------
def loja(M, w=2.6, h=2.2, d=2.2, floors=1, wall="brick", wall_col=(1.0, 1.0, 1.0),
         trim_col=(0.93, 0.90, 0.84), awning_col=(0.55, 0.15, 0.12), awning_alt=(0.90, 0.86, 0.78),
         sign_col=(0.10, 0.18, 0.30), door_col=(0.35, 0.22, 0.14), style="loja", sidewalk=True,
         cornice=True, marquee=False, abandoned=False, awning=True, shutter_col=None):
    wall_mps = {"siding": 1.0, "wood": 1.0, "stucco": 1.15, "brick": 0.9}.get(wall, 1.0)
    wall_swap = (wall == "siding")
    wall_m = M.mat(None, wall_col, 0.84)
    wall_dk = M.mat(None, tom(wall_col, 0.76), 0.86)
    trim = M.mat(None, trim_col, 0.55)
    trim_dk = M.mat(None, tom(trim_col, 0.78), 0.6)
    conc = M.mat(None, (0.82, 0.80, 0.76), 0.94)
    glass = M.mat(None, (0.22, 0.34, 0.44), 0.15, 0.35)
    frame = M.mat(None, (0.09, 0.10, 0.11), 0.5, 0.25)
    door_m = M.mat(None, door_col, 0.65)
    door_pn = M.mat(None, tom(door_col, 0.82), 0.62)
    sign_m = M.mat(None, sign_col, 0.6)
    accent_m = M.mat(None, awning_alt, 0.6)
    cloth_a = M.mat(None, awning_col, 0.92)
    cloth_b = M.mat(None, awning_alt, 0.92)
    garage_m = M.mat(None, (0.86, 0.84, 0.80), 0.7)
    dark = M.mat(None, (0.22, 0.23, 0.25), 0.9)
    metal_m = M.mat(None, (0.72, 0.74, 0.76), 0.6, 0.3)
    warm = M.mat(None, (0.95, 0.85, 0.50), 0.4)
    wood_dk = M.mat(None, (0.36, 0.28, 0.20), 0.9)
    nboard = wood_dk if abandoned else None
    shut_m = M.mat(None, shutter_col, 0.7) if shutter_col else None
    shut_dk = M.mat(None, tom(shutter_col, 0.72), 0.7) if shutter_col else None

    base_h = 0.14
    usable = h - base_h
    if sidewalk:
        M.box(-w / 2.0 - 0.12, w / 2.0 + 0.12, 0, 0.07, d / 2.0, d / 2.0 + 0.55, conc, mps=1.0)
    M.box(-w / 2.0 - 0.025, w / 2.0 + 0.025, 0, base_h, -d / 2.0 - 0.025, d / 2.0 + 0.025, conc, mps=1.2)
    M.box(-w / 2.0, w / 2.0, base_h, h, -d / 2.0, d / 2.0, wall_m, mps=wall_mps, swap=wall_swap, skip=("top", "bottom"))

    if floors >= 2:
        store_top = base_h + usable * 0.44
    else:
        store_top = base_h + usable * 0.68
    sign_y0 = store_top + 0.02
    sign_h = min(0.26, usable * 0.14)
    sign_y1 = sign_y0 + sign_h

    galpao = (style == "galpao")
    dx = w * 0.29
    dw = max(0.28, min(0.42, w * 0.155))
    dh = store_top - base_h - 0.03
    if galpao:
        gw = w * 0.58
        gx = -w * 0.13
        gh = min(usable * 0.56, store_top - base_h - 0.04)
        porta(M, "front", w, d, gx, base_h, gw, gh, garage_m, door_pn, trim, M.mat(None, (0.78, 0.62, 0.30), 0.35, 0.7), garagem=True)
        M.box(gx - gw / 2.0 - 0.12, gx + gw / 2.0 + 0.12, 0, 0.05, d / 2.0, d / 2.0 + 0.45, conc, mps=1.0)
        dwg = w * 0.125
        dhg = usable * 0.54
        porta(M, "front", w, d, dx, base_h, dwg, dhg, door_m, door_pn, trim, M.mat(None, (0.78, 0.62, 0.30), 0.35, 0.7))
        M.box(dx - dwg / 2.0 - 0.12, dx + dwg / 2.0 + 0.12, 0, base_h, d / 2.0, d / 2.0 + 0.26, conc, mps=1.0)
        dh = dhg
    else:
        # vitrine com peitoril de alvenaria
        gx = -w * 0.17
        gw = w * 0.44
        M.box(-w * 0.43, w * 0.43, base_h, base_h + 0.20, d / 2.0, d / 2.0 + 0.05, wall_dk, mps=wall_mps, swap=wall_swap)
        M.box(-w * 0.43, w * 0.43, base_h + 0.20, base_h + 0.24, d / 2.0 + 0.01, d / 2.0 + 0.08, trim, mps=0.8)
        gy0 = base_h + 0.24
        gy1 = store_top - 0.02
        gy = (gy0 + gy1) / 2.0
        gh = gy1 - gy0
        wbox(M, "front", w, d, gx, gy, 0.012, gw, gh, 0.03, glass)
        t = 0.05
        for s in (-1, 1):
            wbox(M, "front", w, d, gx + s * (gw / 2.0 + t / 2.0), gy, 0.04, t, gh + 2 * t, 0.07, frame)
        wbox(M, "front", w, d, gx, gy + gh / 2.0 + t / 2.0, 0.04, gw + 2 * t, t, 0.07, frame)
        wbox(M, "front", w, d, gx, gy - gh / 2.0 - t / 2.0, 0.04, gw + 2 * t, t, 0.07, frame)
        if not abandoned:
            if gw > 0.55:
                for k in (-0.18, 0.18):
                    wbox(M, "front", w, d, gx + k * gw, gy, 0.042, 0.028, gh, 0.05, frame)
            wbox(M, "front", w, d, gx, gy + gh * 0.28, 0.042, gw, 0.028, 0.05, frame)
        else:
            for k in (-0.3, 0.0, 0.3):
                wbox(M, "front", w, d, gx, gy + k * gh, 0.05, gw * 1.02, gh * 0.15, 0.026, nboard, mps=0.5)
        # porta de vidro
        M.box(dx - dw / 2.0 - 0.15, dx + dw / 2.0 + 0.15, 0, base_h, d / 2.0, d / 2.0 + 0.30, conc, mps=1.0)
        porta(M, "front", w, d, dx, base_h, dw, dh, door_m, door_pn, trim,
              M.mat(None, (0.78, 0.62, 0.30), 0.35, 0.7), glass=glass)

    # letreiro com moldura e emblema
    M.box(-w * 0.42, w * 0.42, sign_y0, sign_y1, d / 2.0, d / 2.0 + 0.07, sign_m, mps=0.8)
    bt = 0.024
    M.box(-w * 0.42, w * 0.42, sign_y1 - bt, sign_y1, d / 2.0 + 0.07, d / 2.0 + 0.095, accent_m, mps=0.8)
    M.box(-w * 0.42, w * 0.42, sign_y0, sign_y0 + bt, d / 2.0 + 0.07, d / 2.0 + 0.095, accent_m, mps=0.8)
    for s in (-1, 1):
        x = s * w * 0.42
        M.box(x - bt, x + bt, sign_y0, sign_y1, d / 2.0 + 0.07, d / 2.0 + 0.095, accent_m, mps=0.8)
    M.cyl(0, (sign_y0 + sign_y1) / 2.0, d / 2.0 + 0.085, min(0.08, sign_h * 0.36), 0.025, accent_m, 12, "z")

    # toldo listrado de lona
    if awning and not galpao and not marquee:
        aw_w = w * 0.86
        aw_top = sign_y0 - 0.015
        drop = 0.20
        z_out = d / 2.0 + 0.42
        ns = 6
        for i in range(ns):
            x0 = -aw_w / 2.0 + i * aw_w / ns
            x1 = x0 + aw_w / ns
            m = cloth_a if i % 2 == 0 else cloth_b
            M.face([(x0, aw_top, d / 2.0 + 0.02), (x1, aw_top, d / 2.0 + 0.02),
                    (x1, aw_top - drop, z_out), (x0, aw_top - drop, z_out)], m, mps=0.45)
            M.face([(x0, aw_top - drop, z_out), (x1, aw_top - drop, z_out),
                    (x1, aw_top - drop - 0.09, z_out), (x0, aw_top - drop - 0.09, z_out)], m, mps=0.45)
        for s in (-1, 1):
            xx = s * aw_w / 2.0
            M.face([(xx, aw_top, d / 2.0 + 0.02), (xx, aw_top - drop, z_out), (xx, aw_top - drop, d / 2.0 + 0.02)], cloth_a, mps=0.45)
    if marquee:
        M.box(-w * 0.44, w * 0.44, sign_y0 - 0.06, sign_y0 + 0.02, d / 2.0, d / 2.0 + 0.42, trim, mps=0.8)
        M.box(-w * 0.44, w * 0.44, sign_y0 - 0.14, sign_y0 - 0.06, d / 2.0 + 0.38, d / 2.0 + 0.44, sign_m, mps=0.8)
        for s in (-1, 1):
            M.box(s * w * 0.42 - 0.022, s * w * 0.42 + 0.022, sign_y0 - 0.30, sign_y0 - 0.06, d / 2.0 + 0.50, d / 2.0 + 0.545, trim_dk, mps=0.8)

    # cornija e telhado plano
    if cornice:
        M.box(-w / 2.0 - 0.06, w / 2.0 + 0.06, h - 0.13, h - 0.03, -d / 2.0 - 0.06, d / 2.0 + 0.06, trim, mps=0.8)
        M.box(-w / 2.0 - 0.11, w / 2.0 + 0.11, h - 0.03, h + 0.06, -d / 2.0 - 0.11, d / 2.0 + 0.11, trim, mps=0.8)
        n = max(4, int(w / 0.16))
        for i in range(n):
            x = -w / 2.0 + (i + 0.5) * w / n
            M.box(x - 0.035, x + 0.035, h - 0.20, h - 0.13, d / 2.0 + 0.06, d / 2.0 + 0.11, trim_dk, mps=0.8)
    M.box(-w / 2.0 + 0.04, w / 2.0 - 0.04, h + (0.06 if cornice else 0.0), h + 0.10, -d / 2.0 + 0.04, d / 2.0 - 0.04, dark, mps=1.0)
    M.box(w * 0.16, w * 0.16 + 0.34, h + 0.10, h + 0.28, -d * 0.32, -d * 0.32 + 0.26, metal_m, mps=0.5)

    # andares de cima
    if floors >= 2:
        fh = (h - store_top) / (floors - 1)
        n = max(2, int(round(w / 0.72)))
        ww = min(0.34, w * 0.14)
        wh = min(fh * 0.46, 0.5)
        for f in range(1, floors):
            y = store_top + fh * (f - 0.5)
            for i in range(n):
                x = -w * 0.42 + w * 0.84 * (i + 0.5) / n
                janela(M, "front", w, d, x, y, ww, wh, trim, glass, shut_m, shut_dk, boards_mat=nboard)
    # janelas e portas dos fundos e laterais
    wwb = min(0.34, w * 0.15)
    yw = base_h + (store_top - base_h) * 0.52
    janela(M, "back", w, d, -w * 0.18, yw, wwb, (store_top - base_h) * 0.36, trim, glass, None, None, boards_mat=nboard)
    for side in ("left", "right"):
        janela(M, side, w, d, 0.0, yw, wwb * 0.9, (store_top - base_h) * 0.34, trim, glass, None, None, boards_mat=nboard)
    # luminarias ao lado da porta
    for s in (-1, 1):
        lx = dx + s * (dw / 2.0 + 0.20)
        if -w / 2.0 + 0.09 < lx < w / 2.0 - 0.09 and not (not galpao and s < 0 and lx < gx + gw / 2.0 + 0.12):
            wbox(M, "front", w, d, lx, base_h + dh * 0.86, 0.05, 0.07, 0.12, 0.06, trim_dk)
            wbox(M, "front", w, d, lx, base_h + dh * 0.86, 0.085, 0.045, 0.075, 0.02, warm)


# ---------------------------------------------------------------------------
# Predio de varios andares (hotel, apartamentos, sobrado)
# ---------------------------------------------------------------------------
def predio(M, w=2.2, h=3.0, d=2.0, floors=3, wall="brick", wall_col=(1.0, 1.0, 1.0),
           trim_col=(0.93, 0.90, 0.84), roof_col=(0.30, 0.30, 0.32), canopy=True, fire_escape=False,
           abandoned=False, awning_col=None, awning_alt=(0.90, 0.86, 0.78), cornice=True,
           shutter_col=None, base=True, sign_col=(0.10, 0.18, 0.30), door_col=(0.30, 0.19, 0.13)):
    wall_mps = {"siding": 1.0, "wood": 1.0, "stucco": 1.15, "brick": 0.9}.get(wall, 1.0)
    wall_swap = (wall == "siding")
    wall_m = M.mat(None, wall_col, 0.84)
    trim = M.mat(None, trim_col, 0.55)
    trim_dk = M.mat(None, tom(trim_col, 0.78), 0.6)
    conc = M.mat(None, (0.82, 0.80, 0.76), 0.94)
    glass = M.mat(None, (0.22, 0.34, 0.44), 0.15, 0.35)
    door_m = M.mat(None, door_col, 0.65)
    door_pn = M.mat(None, tom(door_col, 0.82), 0.62)
    brass = M.mat(None, (0.78, 0.62, 0.30), 0.35, 0.7)
    dark = M.mat(None, (0.22, 0.23, 0.25), 0.9)
    metal_m = M.mat(None, (0.26, 0.27, 0.30), 0.55, 0.55)
    sign_m = M.mat(None, sign_col, 0.6)
    warm = M.mat(None, (0.95, 0.85, 0.50), 0.4)
    wood_dk = M.mat(None, (0.36, 0.28, 0.20), 0.9)
    nboard = wood_dk if abandoned else None
    shut_m = M.mat(None, shutter_col, 0.7) if shutter_col else None
    shut_dk = M.mat(None, tom(shutter_col, 0.72), 0.7) if shutter_col else None

    base_h = 0.18 if base else 0.06
    usable = h - base_h
    fh = usable / floors
    M.box(-w / 2.0 - 0.03, w / 2.0 + 0.03, 0, base_h, -d / 2.0 - 0.03, d / 2.0 + 0.03, conc, mps=1.2)
    M.box(-w / 2.0, w / 2.0, base_h, h, -d / 2.0, d / 2.0, wall_m, mps=wall_mps, swap=wall_swap, skip=("top", "bottom"))
    # faixa de rodape em pedra
    M.box(-w / 2.0 - 0.015, w / 2.0 + 0.015, base_h, base_h + 0.08, -d / 2.0 - 0.015, d / 2.0 + 0.015, conc, mps=1.2, skip=("top", "bottom"))

    n = max(2, int(round(w / 0.62)))
    ww = min(0.34, w * 0.15)
    wh = fh * 0.44
    dw = max(0.30, min(0.44, w * 0.17))
    dh = fh * 0.66
    door_x = 0.0
    y_door0 = base_h + 0.06
    porta(M, "front", w, d, door_x, y_door0, dw, dh, door_m, door_pn, trim, brass, glass=glass)
    M.box(-dw / 2.0 - 0.22, dw / 2.0 + 0.22, 0, base_h, d / 2.0, d / 2.0 + 0.30, conc, mps=1.0)
    M.box(-dw / 2.0 - 0.3, dw / 2.0 + 0.3, 0, base_h * 0.5, d / 2.0 + 0.30, d / 2.0 + 0.50, conc, mps=1.0)
    for s in (-1, 1):
        lx = door_x + s * (dw / 2.0 + 0.17)
        wbox(M, "front", w, d, lx, y_door0 + dh * 0.86, 0.05, 0.07, 0.12, 0.06, trim_dk)
        wbox(M, "front", w, d, lx, y_door0 + dh * 0.86, 0.085, 0.045, 0.075, 0.02, warm)

    for f in range(floors):
        y = base_h + fh * (f + 0.56)
        for i in range(n):
            x = -w * 0.42 + w * 0.84 * (i + 0.5) / n
            if f == 0 and abs(x - door_x) < dw / 2.0 + ww * 0.75 + 0.08:
                continue
            janela(M, "front", w, d, x, y, ww, wh, trim, glass, shut_m, shut_dk, boards_mat=nboard)
        for side in ("left", "right"):
            janela(M, side, w, d, 0.0, y, ww, wh, trim, glass, None, None, boards_mat=nboard)
        janela(M, "back", w, d, 0.0, y, ww, wh, trim, glass, None, None, boards_mat=nboard)

    # marquise sobre a porta
    if canopy:
        cy = y_door0 + dh + 0.16
        M.box(-w * 0.30, w * 0.30, cy - 0.08, cy, d / 2.0, d / 2.0 + 0.46, trim, mps=0.8)
        M.box(-w * 0.30, w * 0.30, cy - 0.14, cy - 0.08, d / 2.0 + 0.42, d / 2.0 + 0.48, sign_m, mps=0.8)
        for sx in (-1, 1):
            M.box(sx * w * 0.26 - 0.02, sx * w * 0.26 + 0.02, cy - 0.30, cy - 0.08, d / 2.0 + 0.56, d / 2.0 + 0.60, trim_dk, mps=0.8)
            faixa(M, (sx * w * 0.26, d / 2.0 + 0.46, cy - 0.14), (sx * w * 0.26, d / 2.0 + 0.06, cy - 0.34), 0.03, trim_dk, eixo="z")

    # escada de incendio (estrutura metalica externa)
    if fire_escape:
        x0, x1 = -w * 0.38, -w * 0.06
        zf = d / 2.0 + 0.30
        for f in range(1, floors):
            y = base_h + fh * f + 0.03
            M.box(x0, x1, y - 0.03, y + 0.02, d / 2.0 + 0.04, zf, metal_m, mps=0.5)
            M.box(x0, x1, y + 0.30, y + 0.33, zf - 0.03, zf + 0.01, metal_m, mps=0.5)
            nb = max(3, int((x1 - x0) / 0.11))
            for k in range(nb + 1):
                x = x0 + k * (x1 - x0) / nb
                M.box(x - 0.012, x + 0.012, y + 0.02, y + 0.30, zf - 0.025, zf - 0.002, metal_m, mps=0.5)
            for sx in (x0, x1):
                M.box(sx - 0.012, sx + 0.012, y + 0.02, y + 0.30, d / 2.0 + 0.04, zf, metal_m, mps=0.5)
            # escada entre plataformas
            if f < floors - 1:
                faixa(M, (x0 + 0.04, y + 0.02, zf - 0.06), (x0 + 0.32, y + fh, zf - 0.06), 0.06, metal_m, eixo="z", mps=0.5)
        M.box(x0 + 0.02, x0 + 0.05, base_h, base_h + fh + 0.3, zf - 0.08, zf - 0.05, metal_m, mps=0.5)
        M.box(x0 + 0.28, x0 + 0.31, base_h, base_h + fh + 0.3, zf - 0.08, zf - 0.05, metal_m, mps=0.5)

    # cornija, platibanda e telhado
    if cornice:
        M.box(-w / 2.0 - 0.06, w / 2.0 + 0.06, h - 0.13, h - 0.03, -d / 2.0 - 0.06, d / 2.0 + 0.06, trim, mps=0.8)
        M.box(-w / 2.0 - 0.11, w / 2.0 + 0.11, h - 0.03, h + 0.07, -d / 2.0 - 0.11, d / 2.0 + 0.11, trim, mps=0.8)
        nd = max(4, int(w / 0.16))
        for i in range(nd):
            x = -w / 2.0 + (i + 0.5) * w / nd
            M.box(x - 0.035, x + 0.035, h - 0.20, h - 0.13, d / 2.0 + 0.06, d / 2.0 + 0.11, trim_dk, mps=0.8)
            M.box(x - 0.035, x + 0.035, h - 0.20, h - 0.13, -d / 2.0 - 0.11, -d / 2.0 - 0.06, trim_dk, mps=0.8)
    top = h + (0.07 if cornice else 0.0)
    M.box(-w / 2.0 + 0.03, w / 2.0 - 0.03, top, top + 0.05, -d / 2.0 + 0.03, d / 2.0 - 0.03, dark, mps=1.0)
    roof_t = M.mat(None, roof_col, 0.9)
    # caixas de ar condicionado e respiros no telhado
    for sx, sz in ((0.22, -0.28), (-0.24, 0.22)):
        M.box(sx * w - 0.17, sx * w + 0.17, top + 0.05, top + 0.24, sz * d - 0.13, sz * d + 0.13, M.mat(None, (0.70, 0.72, 0.74), 0.6, 0.3), mps=0.5)
    M.cyl(0.05 * w, top + 0.05 + 0.16, -0.05 * d, 0.055, 0.32, roof_t, 8)
    M.cyl(0.05 * w, top + 0.05 + 0.34, -0.05 * d, 0.09, 0.05, roof_t, 8)

    # toldo sobre a vitrine do primeiro andar (opcional)
    if awning_col and floors >= 1:
        pass


# ---------------------------------------------------------------------------
# Trailer americano (mobile home)
# ---------------------------------------------------------------------------
def trailer(M, w=3.2, h=1.5, d=1.5, color=(0.82, 0.82, 0.78), stripe=(0.25, 0.35, 0.45),
            awning=False, awning_col=(0.55, 0.15, 0.12), awning_alt=(0.90, 0.86, 0.78), door_x=None,
            hitch=True, awning_alt2=None):
    alt2 = awning_alt2 or awning_alt
    metal = M.mat(None, color, 0.7, 0.15)
    metal_grey = M.mat(None, (0.72, 0.74, 0.76), 0.6, 0.2)
    skirt = M.mat(None, (0.36, 0.37, 0.39), 0.6, 0.2)
    trim = M.mat(None, (0.92, 0.91, 0.88), 0.55)
    trim_dk = M.mat(None, (0.72, 0.73, 0.76), 0.6)
    conc = M.mat(None, (0.82, 0.80, 0.76), 0.94)
    glass = M.mat(None, (0.22, 0.34, 0.44), 0.15, 0.35)
    frame = M.mat(None, (0.92, 0.91, 0.88), 0.55)
    door_m = M.mat(None, (0.90, 0.88, 0.84), 0.6)
    door_pn = M.mat(None, tom((0.90, 0.88, 0.84), 0.82), 0.62)
    brass = M.mat(None, (0.78, 0.62, 0.30), 0.35, 0.7)
    cloth_a = M.mat(None, awning_col, 0.92)
    cloth_b = M.mat(None, awning_alt, 0.92)
    stripe_m = M.mat(None, stripe, 0.6, 0.15)
    rubber = M.mat(None, (0.14, 0.14, 0.16), 0.9, 0.1)
    warm = M.mat(None, (0.95, 0.85, 0.50), 0.4)

    # base de concreto
    M.box(-w / 2.0 - 0.14, w / 2.0 + 0.14, 0, 0.05, -d / 2.0 - 0.14, d / 2.0 + 0.14, conc, mps=1.0)
    # corpo
    M.box(-w / 2.0, w / 2.0, 0.22, h, -d / 2.0, d / 2.0, metal, mps=1.0, skip=("top", "bottom"))
    # saia
    M.box(-w / 2.0 + 0.04, w / 2.0 - 0.04, 0.02, 0.24, -d / 2.0 + 0.04, d / 2.0 - 0.04, skirt, mps=0.9, skip=("top", "bottom"))
    for sx in (-1, 1):
        for sz in (-0.3, 0.0, 0.3):
            M.box(sx * (w / 2.0 - 0.06), sx * (w / 2.0 - 0.02), 0.06, 0.12, sz * d - 0.04, sz * d + 0.04, trim_dk, mps=0.8)
    # telhado
    M.box(-w / 2.0 - 0.08, w / 2.0 + 0.08, h, h + 0.06, -d / 2.0 - 0.08, d / 2.0 + 0.08, metal_grey, mps=1.0)
    M.box(-w / 2.0 - 0.10, w / 2.0 + 0.10, h - 0.02, h + 0.02, -d / 2.0 - 0.10, d / 2.0 + 0.10, trim, mps=0.8)
    # faixas
    M.box(-w / 2.0 - 0.01, w / 2.0 + 0.01, h * 0.60, h * 0.66, -d / 2.0 - 0.01, d / 2.0 + 0.01, stripe_m, mps=1.0)
    M.box(-w / 2.0 - 0.01, w / 2.0 + 0.01, h * 0.54, h * 0.58, -d / 2.0 - 0.01, d / 2.0 + 0.01, stripe_m, mps=1.0)
    # janelas da frente
    dx = door_x if door_x is not None else w * 0.30
    dw = w * 0.13
    dh = (h - 0.24) * 0.72
    wy = 0.24 + (h - 0.24) * 0.58
    wh = (h - 0.24) * 0.30
    ww = w * 0.14
    for x in (-w * 0.32, -w * 0.06):
        janela(M, "front", w, d, x, wy, ww, wh, frame, glass, None, None)
    # porta
    porta(M, "front", w, d, dx, 0.24, dw, dh, door_m, door_pn, trim, brass)
    M.box(dx - dw / 2.0 - 0.12, dx + dw / 2.0 + 0.12, 0, 0.05, d / 2.0, d / 2.0 + 0.24, conc, mps=1.0)
    M.box(dx - dw / 2.0 - 0.12, dx + dw / 2.0 + 0.12, 0.05, 0.10, d / 2.0 + 0.24, d / 2.0 + 0.42, conc, mps=1.0)
    lx = dx + dw / 2.0 + 0.16
    if lx < w / 2.0 - 0.06:
        wbox(M, "front", w, d, lx, 0.24 + dh * 0.9, 0.045, 0.07, 0.12, 0.055, trim_dk)
        wbox(M, "front", w, d, lx, 0.24 + dh * 0.9, 0.075, 0.045, 0.075, 0.02, warm)
    # janelas laterais
    for side in ("left", "right"):
        for a in (-d * 0.22, d * 0.22):
            janela(M, side, w, d, a, wy, d * 0.26, wh, frame, glass, None, None)
    # toldo sobre a porta
    if awning:
        aw_w = w * 0.74
        aw_top = h * 0.92
        drop = 0.18
        z_out = d / 2.0 + 0.52
        n = 5
        for i in range(n):
            x0 = -aw_w / 2.0 + i * aw_w / n
            x1 = x0 + aw_w / n
            m = cloth_a if i % 2 == 0 else cloth_b
            M.face([(x0, aw_top, d / 2.0 + 0.02), (x1, aw_top, d / 2.0 + 0.02),
                    (x1, aw_top - drop, z_out), (x0, aw_top - drop, z_out)], m, mps=0.45)
        M.box(-aw_w / 2.0, aw_w / 2.0, aw_top - drop - 0.09, aw_top - drop, z_out - 0.02, z_out + 0.02, trim, mps=0.8)
        for sx in (-1, 1):
            M.box(sx * aw_w / 2.0 - 0.022, sx * aw_w / 2.0 + 0.022, aw_top - drop - 0.26, aw_top - 0.02, z_out - 0.02, z_out + 0.02, trim, mps=0.8)
    # hitch (engate)
    if hitch:
        M.box(-0.18, 0.18, 0.22, 0.30, d / 2.0, d / 2.0 + 0.18, trim, mps=0.8)
        M.box(-0.08, 0.08, 0.20, 0.28, d / 2.0 + 0.18, d / 2.0 + 0.50, trim, mps=0.8)
        M.box(-0.06, 0.06, 0.12, 0.20, d / 2.0 + 0.42, d / 2.0 + 0.50, conc, mps=1.0)
        for sx in (-1, 1):
            faixa(M, (sx * 0.18, 0.26, d / 2.0 + 0.18), (0.0, 0.24, d / 2.0 + 0.50), 0.05, trim, eixo="z")
    # rodas
    for sx in (-1, 1):
        for sz in (0.0,):
            M.cyl(sx * (w / 2.0 - 0.02), 0.24, -d * 0.18, 0.22, 0.12, rubber, 10, "x")
            M.cyl(sx * (w / 2.0 - 0.02), 0.24, -d * 0.18, 0.16, 0.02, trim, 8, "x")
    M.cyl(0, 0.24, -d * 0.18, 0.03, 0.06, trim, 6)


# ---------------------------------------------------------------------------
# Banco (edificio de banco com colunas e frontao)
# ---------------------------------------------------------------------------
def banco(M, w=3.2, h=2.4, d=2.2, wall="brick", wall_col=(1.0, 1.0, 1.0), trim_col=(0.93, 0.90, 0.84),
          roof_col=(0.30, 0.30, 0.32), door_col=(0.32, 0.20, 0.14)):
    wall_mps = {"siding": 1.0, "wood": 1.0, "stucco": 1.15, "brick": 0.9}.get(wall, 1.0)
    wall_swap = (wall == "siding")
    wall_m = M.mat(None, wall_col, 0.84)
    trim = M.mat(None, trim_col, 0.55)
    trim_dk = M.mat(None, tom(trim_col, 0.78), 0.6)
    conc = M.mat(None, (0.82, 0.80, 0.76), 0.94)
    glass = M.mat(None, (0.22, 0.34, 0.44), 0.15, 0.35)
    door_m = M.mat(None, door_col, 0.65)
    door_pn = M.mat(None, tom(door_col, 0.82), 0.62)
    brass = M.mat(None, (0.78, 0.62, 0.30), 0.35, 0.7)
    dark = M.mat(None, (0.22, 0.23, 0.25), 0.9)
    roof_t = M.mat(None, roof_col, 0.9)
    stucco = M.mat(None, (0.94, 0.92, 0.88), 0.7)

    base_h = 0.22
    usable = h - base_h
    # base ampla com degraus
    M.box(-w / 2.0 - 0.10, w / 2.0 + 0.10, 0, base_h, -d / 2.0 - 0.10, d / 2.0 + 0.10, conc, mps=1.2)
    for i in range(3):
        z0 = d / 2.0 + 0.08 + i * 0.16
        z1 = z0 + 0.22
        xh = w * 0.52
        M.box(-xh, xh, 0, base_h * 0.35 + i * 0.06, d / 2.0 + i * 0.16, z1, conc, mps=1.0)
    M.box(-w / 2.0, w / 2.0, base_h, h, -d / 2.0, d / 2.0, wall_m, mps=wall_mps, swap=wall_swap, skip=("top", "bottom"))
    # colunas
    xs = (-w * 0.34, -w * 0.14, w * 0.14, w * 0.34)
    for x in xs:
        M.cyl(x, base_h + 0.06, h - 0.18, 0.085, h - base_h - 0.24, stucco, 12)
        M.box(x - 0.11, x + 0.11, base_h, base_h + 0.10, d / 2.0 + 0.20, d / 2.0 + 0.30, trim, mps=0.8)
        M.box(x - 0.10, x + 0.10, h - 0.18, h - 0.08, d / 2.0 + 0.22, d / 2.0 + 0.32, trim, mps=0.8)
    # entablamento
    M.box(-w / 2.0 - 0.12, w / 2.0 + 0.12, h - 0.18, h + 0.04, d / 2.0 - 0.02, d / 2.0 + 0.40, trim, mps=0.8)
    M.box(-w / 2.0 - 0.14, w / 2.0 + 0.14, h + 0.04, h + 0.12, d / 2.0 - 0.04, d / 2.0 + 0.44, trim, mps=0.8)
    # frontao (triangulo)
    fx0, fx1 = -w / 2.0 - 0.14, w / 2.0 + 0.14
    fy = h + 0.12
    fapex = h + 0.12 + w * 0.16
    M.face([(fx0, fy, d / 2.0 + 0.44), (fx1, fy, d / 2.0 + 0.44), (0, fapex, d / 2.0 + 0.44)], stucco, mps=1.0)
    M.face([(fx0, fy, d / 2.0 + 0.42), (0, fapex, d / 2.0 + 0.42), (fx1, fy, d / 2.0 + 0.42)], trim, mps=0.8)
    faixa(M, (fx0, fy, d / 2.0 + 0.44), (0, fapex, d / 2.0 + 0.44), 0.05, trim, eixo="z")
    faixa(M, (0, fapex, d / 2.0 + 0.44), (fx1, fy, d / 2.0 + 0.44), 0.05, trim, eixo="z")
    # emblema circular no frontao
    M.cyl(0, h + 0.12 + w * 0.06, d / 2.0 + 0.46, 0.12, 0.025, M.mat(None, (0.78, 0.62, 0.30), 0.35, 0.7), 14, "z")
    # porta dupla central
    dw = w * 0.20
    dh = usable * 0.52
    y0 = base_h
    porta(M, "front", w, d, 0, y0, dw, dh, door_m, door_pn, trim, brass, glass=glass)
    # segunda folha
    porta(M, "front", w, d, dw + 0.005, y0, dw, dh, door_m, door_pn, trim, brass, glass=glass)
    # janela alta sobre a porta
    M.box(-w * 0.18, w * 0.18, base_h + dh + 0.06, base_h + dh + 0.34, d / 2.0 + 0.04, d / 2.0 + 0.07, glass, mps=1.0)
    M.box(-w * 0.18, w * 0.18, base_h + dh + 0.06, base_h + dh + 0.34, d / 2.0, d / 2.0 + 0.04, trim, mps=0.8)
    M.box(-w * 0.20, -w * 0.18, base_h + dh + 0.06, base_h + dh + 0.34, d / 2.0 + 0.04, d / 2.0 + 0.07, trim, mps=0.8)
    M.box(w * 0.18, w * 0.20, base_h + dh + 0.06, base_h + dh + 0.34, d / 2.0 + 0.04, d / 2.0 + 0.07, trim, mps=0.8)
    M.box(-w * 0.18, w * 0.18, base_h + dh + 0.34, base_h + dh + 0.38, d / 2.0 + 0.04, d / 2.0 + 0.07, trim, mps=0.8)
    # janelas laterais
    for side in ("left", "right"):
        for f in (0.35, 0.62):
            janela(M, side, w, d, 0.0, base_h + usable * f, 0.40, 0.30, trim, glass, None, None)
    janela(M, "back", w, d, 0.0, base_h + usable * 0.5, 0.40, 0.30, trim, glass, None, None)
    # telhado plano
    M.box(-w / 2.0 + 0.04, w / 2.0 - 0.04, h + 0.12, h + 0.16, -d / 2.0 + 0.04, d / 2.0 - 0.04, roof_t, mps=1.0)


# ---------------------------------------------------------------------------
# Banheiro publico
# ---------------------------------------------------------------------------
def banheiro(M, w=2.2, h=2.0, d=1.6, wall="stucco", wall_col=(0.90, 0.88, 0.82),
             trim_col=(0.93, 0.90, 0.84), door_col=(0.25, 0.34, 0.52), door_col2=(0.55, 0.24, 0.28)):
    wall_mps = {"siding": 1.0, "wood": 1.0, "stucco": 1.15, "brick": 0.9}.get(wall, 1.0)
    wall_swap = (wall == "siding")
    wall_m = M.mat(None, wall_col, 0.84)
    trim = M.mat(None, trim_col, 0.55)
    trim_dk = M.mat(None, tom(trim_col, 0.78), 0.6)
    conc = M.mat(None, (0.82, 0.80, 0.76), 0.94)
    glass = M.mat(None, (0.22, 0.34, 0.44), 0.15, 0.35)
    door_m1 = M.mat(None, door_col, 0.65)
    door_m2 = M.mat(None, door_col2, 0.65)
    door_pn = M.mat(None, tom(door_col, 0.82), 0.62)
    brass = M.mat(None, (0.78, 0.62, 0.30), 0.35, 0.7)
    sign_b = M.mat(None, (0.28, 0.44, 0.78), 0.6)
    sign_r = M.mat(None, (0.78, 0.28, 0.32), 0.6)
    dark = M.mat(None, (0.22, 0.23, 0.25), 0.9)
    roof_t = M.mat(None, (0.34, 0.34, 0.36), 0.9)

    base_h = 0.16
    usable = h - base_h
    M.box(-w / 2.0 - 0.03, w / 2.0 + 0.03, 0, base_h, -d / 2.0 - 0.03, d / 2.0 + 0.03, conc, mps=1.2)
    M.box(-w / 2.0, w / 2.0, base_h, h, -d / 2.0, d / 2.0, wall_m, mps=wall_mps, swap=wall_swap, skip=("top", "bottom"))
    # duas portas
    dw = w * 0.34
    dh = usable * 0.74
    y0 = base_h
    for sx, dm, sm in ((-0.5, door_m1, sign_b), (0.5, door_m2, sign_r)):
        x = sx * w * 0.28
        porta(M, "front", w, d, x, y0, dw, dh, dm, door_pn, trim, brass, glass=glass)
        M.box(x - dw / 2.0 - 0.12, x + dw / 2.0 + 0.12, 0, base_h, d / 2.0, d / 2.0 + 0.24, conc, mps=1.0)
        M.box(x - 0.24, x + 0.24, base_h + dh + 0.04, base_h + dh + 0.20, d / 2.0 + 0.05, d / 2.0 + 0.08, sm, mps=0.8)
    # janelas de ventilacao
    for side in ("left", "right"):
        janela(M, side, w, d, 0.0, base_h + usable * 0.62, 0.30, 0.22, trim, glass, None, None)
    janela(M, "back", w, d, 0.0, base_h + usable * 0.58, 0.34, 0.24, trim, glass, None, None)
    # cornija e telhado
    M.box(-w / 2.0 - 0.06, w / 2.0 + 0.06, h - 0.14, h - 0.04, -d / 2.0 - 0.06, d / 2.0 + 0.06, trim, mps=0.8)
    M.box(-w / 2.0 - 0.10, w / 2.0 + 0.10, h - 0.04, h + 0.06, -d / 2.0 - 0.10, d / 2.0 + 0.10, trim, mps=0.8)
    M.box(-w / 2.0 + 0.04, w / 2.0 - 0.04, h + 0.06, h + 0.10, -d / 2.0 + 0.04, d / 2.0 - 0.04, roof_t, mps=1.0)
    M.cyl(0, h + 0.10 + 0.30, -d / 2.0 + 0.35, 0.06, 0.6, dark, 8)


# ---------------------------------------------------------------------------
# Guiche de atendimento (quiosque)
# ---------------------------------------------------------------------------
def guiche(M, w=1.6, h=1.9, d=1.5, wall="stucco", wall_col=(0.88, 0.84, 0.76),
           trim_col=(0.93, 0.90, 0.84), door_col=(0.35, 0.22, 0.14)):
    wall_mps = {"siding": 1.0, "wood": 1.0, "stucco": 1.15, "brick": 0.9}.get(wall, 1.0)
    wall_swap = (wall == "siding")
    wall_m = M.mat(None, wall_col, 0.84)
    lower = M.mat(None, tom(wall_col, 0.88), 0.84)
    trim = M.mat(None, trim_col, 0.55)
    trim_dk = M.mat(None, tom(trim_col, 0.78), 0.6)
    conc = M.mat(None, (0.82, 0.80, 0.76), 0.94)
    glass = M.mat(None, (0.22, 0.34, 0.44), 0.15, 0.35)
    frame = M.mat(None, (0.09, 0.10, 0.11), 0.5, 0.25)
    door_m = M.mat(None, door_col, 0.65)
    door_pn = M.mat(None, tom(door_col, 0.82), 0.62)
    brass = M.mat(None, (0.78, 0.62, 0.30), 0.35, 0.7)
    roof_t = M.mat(None, (0.28, 0.30, 0.34), 0.9)
    warm = M.mat(None, (0.95, 0.85, 0.50), 0.4)

    base_h = 0.18
    split = base_h + (h - base_h) * 0.48
    M.box(-w / 2.0 - 0.03, w / 2.0 + 0.03, 0, base_h, -d / 2.0 - 0.03, d / 2.0 + 0.03, conc, mps=1.2)
    M.box(-w / 2.0, w / 2.0, base_h, split, -d / 2.0, d / 2.0, lower, mps=wall_mps, swap=wall_swap, skip=("top", "bottom"))
    M.box(-w / 2.0, w / 2.0, split, h, -d / 2.0, d / 2.0, wall_m, mps=wall_mps, swap=wall_swap, skip=("top", "bottom"))
    # janelas de vidro
    for side in ("front", "left", "right", "back"):
        if side == "front":
            janela(M, side, w, d, 0.0, split + (h - split) / 2.0, w * 0.55, (h - split) * 0.72, frame, glass, None, None)
        else:
            janela(M, side, w, d, 0.0, split + (h - split) / 2.0, d * 0.55, (h - split) * 0.72, frame, glass, None, None)
    # porta
    porta(M, "front", w, d, 0.0, base_h, w * 0.42, split - base_h - 0.04, door_m, door_pn, trim, brass)
    # balcao de atendimento
    M.box(-w * 0.42, w * 0.42, split * 0.9, split * 0.9 + 0.08, d / 2.0, d / 2.0 + 0.28, trim, mps=0.8)
    M.box(-w * 0.44, w * 0.44, split * 0.9 + 0.08, split * 0.9 + 0.12, d / 2.0 + 0.24, d / 2.0 + 0.30, trim_dk, mps=0.8)
    # telhado com beiral
    M.box(-w / 2.0 - 0.12, w / 2.0 + 0.12, h - 0.10, h, -d / 2.0 - 0.12, d / 2.0 + 0.12, roof_t, mps=1.0)
    M.box(-w / 2.0 - 0.16, w / 2.0 + 0.16, h, h + 0.06, -d / 2.0 - 0.16, d / 2.0 + 0.16, roof_t, mps=1.0)
    M.box(-w / 2.0 - 0.10, w / 2.0 + 0.10, h + 0.06, h + 0.10, -d / 2.0 - 0.10, d / 2.0 + 0.10, trim, mps=0.8)
    for sx in (-1, 1):
        M.box(sx * w * 0.3, sx * w * 0.3 + 0.02 * sx, h - 0.04, h + 0.10, d / 2.0 + 0.16, d / 2.0 + 0.20, trim_dk, mps=0.8)
    M.box(0, 0.06, h + 0.10, h + 0.22, d / 2.0 + 0.18, d / 2.0 + 0.24, warm, mps=0.8)


# ---------------------------------------------------------------------------
# Pedagio / cabine de cobranca com barreira
# ---------------------------------------------------------------------------
def pedagio(M, w=1.78, h=1.88, d=0.85, wall="stucco", wall_col=(0.88, 0.84, 0.76),
            trim_col=(0.93, 0.90, 0.84)):
    wall_mps = {"siding": 1.0, "wood": 1.0, "stucco": 1.15, "brick": 0.9}.get(wall, 1.0)
    wall_swap = (wall == "siding")
    wall_m = M.mat(None, wall_col, 0.84)
    trim = M.mat(None, trim_col, 0.55)
    trim_dk = M.mat(None, tom(trim_col, 0.78), 0.6)
    conc = M.mat(None, (0.82, 0.80, 0.76), 0.94)
    glass = M.mat(None, (0.22, 0.34, 0.44), 0.15, 0.35)
    frame = M.mat(None, (0.09, 0.10, 0.11), 0.5, 0.25)
    roof_t = M.mat(None, (0.30, 0.32, 0.36), 0.9)
    dark = M.mat(None, (0.22, 0.23, 0.25), 0.9)
    red = M.mat(None, (0.78, 0.18, 0.18), 0.6)
    white = M.mat(None, (0.92, 0.92, 0.90), 0.6)

    base_h = 0.12
    usable = h - base_h
    M.box(-w / 2.0 - 0.04, w / 2.0 + 0.04, 0, base_h, -d / 2.0 - 0.04, d / 2.0 + 0.04, conc, mps=1.2)
    M.box(-w / 2.0, w / 2.0, base_h, h, -d / 2.0, d / 2.0, wall_m, mps=wall_mps, swap=wall_swap, skip=("top", "bottom"))
    # janelas em tres lados
    for side in ("front", "left", "right"):
        ww = (w if side == "front" else d) * 0.62
        wh = usable * 0.40
        janela(M, side, w, d, 0.0, base_h + usable * 0.55, ww, wh, frame, glass, None, None)
    # porta dos fundos
    porta(M, "back", w, d, 0.0, base_h, w * 0.44, usable * 0.70, M.mat(None, (0.45, 0.28, 0.16), 0.65),
          M.mat(None, tom((0.45, 0.28, 0.16), 0.82), 0.62), trim, M.mat(None, (0.78, 0.62, 0.30), 0.35, 0.7))
    # telhado com beiral
    M.box(-w / 2.0 - 0.18, w / 2.0 + 0.18, h - 0.10, h, -d / 2.0 - 0.18, d / 2.0 + 0.18, roof_t, mps=1.0)
    M.box(-w / 2.0 - 0.22, w / 2.0 + 0.22, h, h + 0.06, -d / 2.0 - 0.22, d / 2.0 + 0.22, roof_t, mps=1.0)
    M.box(-w / 2.0 - 0.16, w / 2.0 + 0.16, h + 0.06, h + 0.10, -d / 2.0 - 0.16, d / 2.0 + 0.16, trim, mps=0.8)
    # barreira listrada
    M.cyl(w / 2.0 + 0.10, 0.75, d / 2.0, 0.045, 1.5, dark, 8)
    # braço da barreira
    for i in range(8):
        x0 = w / 2.0 + 0.10
        x1 = x0 + 0.12
        y0 = 1.25 + (i % 2) * 0.0
        m = red if i % 2 == 0 else white
        M.box(x0, x1, 1.20, 1.32, d / 2.0 - 0.05 + i * 0.0, d / 2.0 + 0.05 + i * 0.0, m, mps=0.5)
    # cilindro horizontal (braço) aproximado por caixa longa
    M.box(w / 2.0 + 0.10, w / 2.0 + 2.10, 1.20, 1.32, d / 2.0 - 0.06, d / 2.0 + 0.06, red, mps=0.5)
    for i in range(5):
        x = w / 2.0 + 0.10 + (i + 0.5) * 2.0 / 5.0
        M.box(x - 0.18, x + 0.18, 1.20, 1.32, d / 2.0 - 0.06, d / 2.0 + 0.06, white if i % 2 else red, mps=0.5)


# ---------------------------------------------------------------------------
# Estufa (greenhouse)
# ---------------------------------------------------------------------------
def estufa(M, w=1.55, h=1.5, d=1.95, wood_col=(0.34, 0.22, 0.12), glass_col=(0.78, 0.90, 0.95)):
    wood = M.mat(None, wood_col, 0.8)
    wood_dk = M.mat(None, tom(wood_col, 0.78), 0.85)
    glass = M.mat(None, glass_col, 0.1, 0.25)
    frame = M.mat(None, (0.92, 0.90, 0.86), 0.6)
    conc = M.mat(None, (0.82, 0.80, 0.76), 0.94)
    dark = M.mat(None, (0.22, 0.23, 0.25), 0.9)

    base_h = 0.16
    M.box(-w / 2.0 - 0.04, w / 2.0 + 0.04, 0, base_h, -d / 2.0 - 0.04, d / 2.0 + 0.04, conc, mps=1.2)
    # paredes de vidro com montantes de madeira
    M.box(-w / 2.0, w / 2.0, base_h, h, -d / 2.0, d / 2.0, glass, mps=1.0, skip=("top", "bottom"))
    # montantes verticais e horizontais (madeira)
    for sx in (-w / 2.0 + 0.02, 0.0, w / 2.0 - 0.02):
        M.box(sx - 0.04, sx + 0.04, base_h, h, -d / 2.0 - 0.02, -d / 2.0 + 0.02, wood, mps=0.8)
        M.box(sx - 0.04, sx + 0.04, base_h, h, d / 2.0 - 0.02, d / 2.0 + 0.02, wood, mps=0.8)
    for sz in (-d / 2.0 + 0.02, 0.0, d / 2.0 - 0.02):
        M.box(-w / 2.0 - 0.02, -w / 2.0 + 0.02, base_h, h, sz - 0.04, sz + 0.04, wood, mps=0.8)
        M.box(w / 2.0 - 0.02, w / 2.0 + 0.02, base_h, h, sz - 0.04, sz + 0.04, wood, mps=0.8)
    M.box(-w / 2.0, w / 2.0, base_h + (h - base_h) * 0.5, base_h + (h - base_h) * 0.5 + 0.05, -d / 2.0, d / 2.0, wood, mps=0.8)
    # porta (madeira + vidro)
    porta(M, "front", w, d, 0.0, base_h, w * 0.42, (h - base_h) * 0.78, wood, wood_dk, frame, M.mat(None, (0.78, 0.62, 0.30), 0.35, 0.7), glass=glass)
    # telhado de vidro com cumeeira de madeira
    rise = h * 0.34
    telhado(M, w, d, h, rise, 0.12, "x", wood, glass, wood_dk, wood_dk, wood_dk, 1.0, False, M.mat(None, (1, 1, 1), 0.88), conc, chimney=False, vent=False)


# ---------------------------------------------------------------------------
# Posto de combustivel
# ---------------------------------------------------------------------------
def posto(M, w=2.8, h=2.8, d=2.6, wall="stucco", wall_col=(0.90, 0.88, 0.82),
          trim_col=(0.93, 0.90, 0.84), awning_col=(0.92, 0.90, 0.88), awning_alt=(0.78, 0.18, 0.18)):
    wall_mps = {"siding": 1.0, "wood": 1.0, "stucco": 1.15, "brick": 0.9}.get(wall, 1.0)
    wall_swap = (wall == "siding")
    wall_m = M.mat(None, wall_col, 0.84)
    trim = M.mat(None, trim_col, 0.55)
    trim_dk = M.mat(None, tom(trim_col, 0.78), 0.6)
    conc = M.mat(None, (0.82, 0.80, 0.76), 0.94)
    glass = M.mat(None, (0.22, 0.34, 0.44), 0.15, 0.35)
    frame = M.mat(None, (0.09, 0.10, 0.11), 0.5, 0.25)
    dark = M.mat(None, (0.22, 0.23, 0.25), 0.9)
    canopy_m = M.mat(None, awning_col, 0.6)
    accent_m = M.mat(None, awning_alt, 0.6)
    metal_m = M.mat(None, (0.72, 0.74, 0.76), 0.6, 0.3)
    warm = M.mat(None, (0.95, 0.85, 0.50), 0.4)
    door_m = M.mat(None, (0.40, 0.26, 0.16), 0.65)
    door_pn = M.mat(None, tom((0.40, 0.26, 0.16), 0.82), 0.62)
    brass = M.mat(None, (0.78, 0.62, 0.30), 0.35, 0.7)

    # laje de concreto
    M.box(-w / 2.0 - 0.12, w / 2.0 + 0.12, 0, 0.08, -d / 2.0 - 0.12, d / 2.0 + 0.55, conc, mps=1.0)
    # loja de conveniencia (fundo)
    sw = w * 0.84
    sh = h * 0.62
    sd = d * 0.42
    sx = 0.0
    sz = -d / 2.0 + sd / 2.0
    M.box(sx - sw / 2.0, sx + sw / 2.0, 0.08, 0.08 + sh, sz - sd / 2.0, sz + sd / 2.0, wall_m, mps=wall_mps, swap=wall_swap, skip=("top", "bottom"))
    M.box(sx - sw / 2.0 - 0.02, sx + sw / 2.0 + 0.02, 0.08, 0.08 + 0.10, sz - sd / 2.0 - 0.02, sz + sd / 2.0 + 0.02, conc, mps=1.2)
    # vitrine
    gw = sw * 0.52
    gy = 0.08 + sh * 0.50
    gh = sh * 0.34
    wbox(M, "front", w, d, 0.0, gy, 0.012, gw, gh, 0.03, glass) if False else None
    M.box(-gw / 2.0, gw / 2.0, 0.08 + sh * 0.28, 0.08 + sh * 0.72, sz + sd / 2.0, sz + sd / 2.0 + 0.03, glass, mps=1.0)
    M.box(-gw / 2.0 - 0.04, gw / 2.0 + 0.04, 0.08 + sh * 0.24, 0.08 + sh * 0.28, sz + sd / 2.0 - 0.02, sz + sd / 2.0 + 0.05, frame, mps=0.8)
    M.box(-gw / 2.0 - 0.04, gw / 2.0 + 0.04, 0.08 + sh * 0.72, 0.08 + sh * 0.76, sz + sd / 2.0 - 0.02, sz + sd / 2.0 + 0.05, frame, mps=0.8)
    M.box(-0.025, 0.025, 0.08 + sh * 0.24, 0.08 + sh * 0.76, sz + sd / 2.0 - 0.02, sz + sd / 2.0 + 0.05, frame, mps=0.8)
    # porta
    dw = sw * 0.16
    dh = sh * 0.72
    porta(M, "front", w, d, sw * 0.28, 0.08, dw, dh, door_m, door_pn, trim, brass, glass=glass)
    # letreiro
    M.box(-sw * 0.42, sw * 0.42, 0.08 + sh + 0.02, 0.08 + sh + 0.16, sz - sd / 2.0 - 0.02, sz - sd / 2.0 + 0.07, accent_m, mps=0.8)
    # cornija da loja
    M.box(-sw / 2.0 - 0.04, sw / 2.0 + 0.04, 0.08 + sh, 0.08 + sh + 0.06, sz - sd / 2.0 - 0.04, sz + sd / 2.0 + 0.04, trim, mps=0.8)
    M.box(-sw / 2.0 + 0.04, sw / 2.0 - 0.04, 0.08 + sh + 0.06, 0.08 + sh + 0.10, sz - sd / 2.0 + 0.04, sz + sd / 2.0 - 0.04, dark, mps=1.0)
    # cobertura do posto
    ch = h * 0.84
    M.box(-w / 2.0 - 0.06, w / 2.0 + 0.06, ch - 0.08, ch, -d / 2.0 - 0.12, d / 2.0 + 0.55, canopy_m, mps=1.0)
    M.box(-w / 2.0 - 0.10, w / 2.0 + 0.10, ch, ch + 0.12, -d / 2.0 - 0.16, d / 2.0 + 0.59, canopy_m, mps=1.0)
    M.box(-w / 2.0 - 0.08, w / 2.0 + 0.08, ch + 0.12, ch + 0.16, -d / 2.0 - 0.14, d / 2.0 + 0.57, accent_m, mps=0.8)
    # pilares
    for sx in (-w * 0.34, w * 0.34):
        for sz in (-d * 0.12, d * 0.40):
            M.box(sx - 0.07, sx + 0.07, 0.08, ch - 0.08, sz - 0.07, sz + 0.07, trim, mps=0.8)
            M.box(sx - 0.09, sx + 0.09, ch - 0.08, ch - 0.02, sz - 0.09, sz + 0.09, trim_dk, mps=0.8)
    # bombas
    for sx in (-w * 0.16, w * 0.16):
        M.box(sx - 0.15, sx + 0.15, 0.08, 0.52, d * 0.18, d * 0.18 + 0.22, dark, mps=0.8)
        M.box(sx - 0.13, sx + 0.13, 0.52, 0.56, d * 0.18, d * 0.18 + 0.22, dark, mps=0.8)
        M.box(sx - 0.09, sx + 0.09, 0.28, 0.44, d * 0.18 + 0.22, d * 0.18 + 0.25, glass, mps=1.0)
        M.box(sx - 0.025, sx + 0.025, 0.44, 0.56, d * 0.18 + 0.22, d * 0.18 + 0.25, accent_m, mps=0.8)
        # mangueira
        M.box(sx + 0.10, sx + 0.13, 0.08, 0.30, d * 0.18 + 0.24, d * 0.18 + 0.27, dark, mps=0.8)
    # luminarias sob a cobertura
    for sx in (-w * 0.22, 0.0, w * 0.22):
        M.box(sx - 0.07, sx + 0.07, ch - 0.06, ch - 0.02, -d * 0.05, d * 0.05, warm, mps=0.8)


# == FIM DA PARTE 4 ==


# ---------------------------------------------------------------------------
# Parte 5: tabela CASAS (caminho relativo -> builder) + refaz_casas() + CLI
# ---------------------------------------------------------------------------
CASAS = {}


# Casas americanas / suburbanas
CASAS['Models/american/building_terrace.glb'] = lambda M: predio(M, w=2.6, h=3.0, d=2.0, floors=2, wall='brick', wall_col=(0.88, 0.86, 0.82), trim_col=(0.93, 0.90, 0.84), cornice=True)
CASAS['Models/american/building_terrace2.glb'] = lambda M: predio(M, w=2.4, h=3.3, d=2.0, floors=3, wall='brick', wall_col=(0.90, 0.82, 0.74), trim_col=(0.93, 0.90, 0.84), cornice=True)
CASAS['Models/american/colonial_victoria.glb'] = lambda M: casa(M, w=2.4, h=2.4, d=2.1, floors=2, wall='stucco', wall_col=(0.92, 0.90, 0.86), roof_tex='tile', roof_col=(0.45, 0.30, 0.22), trim_col=(0.94, 0.93, 0.89), door_col=(0.35, 0.22, 0.14), porch=True, chimney=True)
CASAS['Models/american/cottage_varanda.glb'] = lambda M: casa(M, w=2.2, h=1.8, d=1.7, wall='siding', wall_col=(0.92, 0.90, 0.84), roof_tex='roof', roof_col=(0.40, 0.28, 0.20), trim_col=(0.94, 0.93, 0.89), door_col=(0.48, 0.17, 0.13), porch=True, porch_w=0.9)
CASAS['Models/american/house_garagem.glb'] = lambda M: casa(M, w=2.6, h=1.9, d=2.1, wall='siding', wall_col=(0.90, 0.88, 0.82), roof_tex='roof', roof_col=(0.42, 0.30, 0.22), trim_col=(0.94, 0.93, 0.89), door_col=(0.48, 0.17, 0.13), garage=True, chimney=True)
CASAS['Models/american/house_suburbano.glb'] = lambda M: casa(M, w=2.5, h=1.9, d=2.1, wall='siding', wall_col=(0.92, 0.90, 0.86), roof_tex='roof', roof_col=(0.42, 0.30, 0.22), trim_col=(0.94, 0.93, 0.89), door_col=(0.48, 0.17, 0.13), porch=True, chimney=True)
CASAS['Models/american/house_suburbano2.glb'] = lambda M: casa(M, w=2.6, h=2.1, d=2.1, wall='siding', wall_col=(0.94, 0.93, 0.90), roof_tex='roof', roof_col=(0.38, 0.42, 0.50), trim_col=(0.94, 0.93, 0.89), door_col=(0.48, 0.17, 0.13), chimney=True)
CASAS['Models/american/trailer_antigo.glb'] = lambda M: trailer(M, w=3.2, h=1.5, d=1.5, color=(0.88, 0.86, 0.82), stripe=(0.30, 0.40, 0.50))
CASAS['Models/american/trailer_double.glb'] = lambda M: trailer(M, w=3.4, h=1.5, d=1.6, color=(0.86, 0.84, 0.80), stripe=(0.35, 0.45, 0.55), awning=True)
CASAS['Models/american/trailer_luxo.glb'] = lambda M: trailer(M, w=3.2, h=1.5, d=1.5, color=(0.92, 0.90, 0.86), stripe=(0.70, 0.55, 0.25), awning=True)
CASAS['Models/american/trailer_park.glb'] = lambda M: trailer(M, w=3.2, h=1.5, d=1.5, color=(0.80, 0.84, 0.88), stripe=(0.25, 0.45, 0.65), awning=True)

# Casinhas
CASAS['Models/casinha_colorida.glb'] = lambda M: casa(M, w=1.9, h=1.6, d=1.6, wall='stucco', wall_col=(0.35, 0.75, 0.70), roof_tex='roof', roof_col=(0.72, 0.28, 0.22), trim_col=(0.94, 0.93, 0.89), door_col=(0.72, 0.28, 0.22))
CASAS['Models/casinha_estilo_antigo.glb'] = lambda M: casa(M, w=2.1, h=1.9, d=1.8, wall='wood', wall_col=(0.82, 0.75, 0.62), roof_tex='tile', roof_col=(0.40, 0.28, 0.20), trim_col=(0.94, 0.93, 0.89), door_col=(0.48, 0.17, 0.13))
CASAS['Models/casinha_favela.glb'] = lambda M: casa(M, w=1.5, h=1.3, d=1.4, wall='wood', wall_col=(0.72, 0.42, 0.30), roof_tex='metal', roof_col=(0.55, 0.55, 0.58), trim_col=(0.90, 0.88, 0.84), door_col=(0.48, 0.17, 0.13), abandoned=True, bushes=False)
CASAS['Models/casinha_madeira.glb'] = lambda M: casa(M, w=1.8, h=1.5, d=1.6, wall='wood', wall_col=(0.66, 0.46, 0.30), roof_tex='roof', roof_col=(0.40, 0.28, 0.20), trim_col=(0.94, 0.93, 0.89), door_col=(0.48, 0.17, 0.13))
CASAS['Models/casinha_media.glb'] = lambda M: casa(M, w=2.3, h=2.4, d=2.0, floors=2, wall='siding', wall_col=(0.92, 0.90, 0.84), roof_tex='roof', roof_col=(0.72, 0.30, 0.24), trim_col=(0.94, 0.93, 0.89), door_col=(0.48, 0.17, 0.13))
CASAS['Models/casinha_pequena.glb'] = lambda M: casa(M, w=1.6, h=1.4, d=1.5, wall='stucco', wall_col=(0.94, 0.93, 0.90), roof_tex='roof', roof_col=(0.48, 0.30, 0.22), trim_col=(0.94, 0.93, 0.89), door_col=(0.48, 0.17, 0.13))
CASAS['Models/casinha_popular_01.glb'] = lambda M: casa(M, w=1.8, h=1.5, d=1.6, wall='siding', wall_col=(0.75, 0.84, 0.90), roof_tex='roof', roof_col=(0.45, 0.48, 0.52), trim_col=(0.94, 0.93, 0.89), door_col=(0.48, 0.17, 0.13))
CASAS['Models/casinha_popular_02.glb'] = lambda M: casa(M, w=1.8, h=1.5, d=1.6, wall='stucco', wall_col=(0.92, 0.78, 0.66), roof_tex='roof', roof_col=(0.48, 0.30, 0.22), trim_col=(0.94, 0.93, 0.89), door_col=(0.48, 0.17, 0.13))
CASAS['Models/casinha_simples.glb'] = lambda M: casa(M, w=1.7, h=1.4, d=1.5, wall='stucco', wall_col=(0.90, 0.88, 0.82), roof_tex='roof', roof_col=(0.52, 0.34, 0.24), trim_col=(0.94, 0.93, 0.89), door_col=(0.48, 0.17, 0.13))
CASAS['Models/casinha_varanda.glb'] = lambda M: casa(M, w=2.2, h=1.8, d=1.7, wall='siding', wall_col=(0.94, 0.90, 0.80), roof_tex='roof', roof_col=(0.42, 0.26, 0.20), trim_col=(0.94, 0.93, 0.89), door_col=(0.48, 0.17, 0.13), porch=True)

# Casas gerais
CASAS['Models/casa_quebrada.glb'] = lambda M: casa(M, w=2.2, h=1.9, d=1.8, wall='wood', wall_col=(0.72, 0.68, 0.62), roof_tex='roof', roof_col=(0.50, 0.48, 0.46), trim_col=(0.90, 0.88, 0.84), door_col=(0.48, 0.17, 0.13), abandoned=True, bushes=False)
CASAS['Models/colonial.glb'] = lambda M: casa(M, w=2.4, h=2.4, d=2.1, floors=2, wall='stucco', wall_col=(0.92, 0.90, 0.86), roof_tex='tile', roof_col=(0.30, 0.30, 0.32), trim_col=(0.94, 0.93, 0.89), door_col=(0.48, 0.17, 0.13), chimney=True)
CASAS['Models/cottage.glb'] = lambda M: casa(M, w=2.0, h=1.7, d=1.8, wall='stucco', wall_col=(0.94, 0.92, 0.88), roof_tex='roof', roof_col=(0.40, 0.28, 0.20), trim_col=(0.94, 0.93, 0.89), door_col=(0.48, 0.17, 0.13), porch=True)
CASAS['Models/ranch.glb'] = lambda M: casa(M, w=2.6, h=1.9, d=2.0, wall='wood', wall_col=(0.86, 0.74, 0.58), roof_tex='roof', roof_col=(0.48, 0.30, 0.20), trim_col=(0.94, 0.93, 0.89), door_col=(0.48, 0.17, 0.13), porch=True, chimney=True)
CASAS['Models/mansao_dona_sol.glb'] = lambda M: casa(M, w=3.0, h=2.6, d=2.4, floors=2, wall='stucco', wall_col=(0.94, 0.92, 0.88), roof_tex='tile', roof_col=(0.34, 0.28, 0.24), trim_col=(0.94, 0.93, 0.89), door_col=(0.48, 0.17, 0.13), porch=True, chimney=True, dormer=True)
CASAS['Models/casarao_comendador.glb'] = lambda M: casa(M, w=2.8, h=2.5, d=2.2, floors=2, wall='brick', wall_col=(0.86, 0.82, 0.78), roof_tex='tile', roof_col=(0.34, 0.28, 0.24), trim_col=(0.94, 0.93, 0.89), door_col=(0.48, 0.17, 0.13), chimney=True)
CASAS['Models/kitnet.glb'] = lambda M: casa(M, w=1.9, h=1.8, d=1.7, wall='stucco', wall_col=(0.90, 0.88, 0.82), roof_tex='roof', roof_col=(0.42, 0.30, 0.22), trim_col=(0.94, 0.93, 0.89), door_col=(0.48, 0.17, 0.13))
CASAS['Models/celeiro.glb'] = lambda M: casa(M, w=2.8, h=2.2, d=2.4, wall='wood', wall_col=(0.74, 0.40, 0.26), roof_tex='roof', roof_col=(0.40, 0.28, 0.20), trim_col=(0.94, 0.93, 0.89), door_col=(0.48, 0.17, 0.13), barn=True, porch=False)
CASAS['Models/hotel.glb'] = lambda M: predio(M, w=3.0, h=4.0, d=2.4, floors=4, wall='brick', wall_col=(0.88, 0.86, 0.82), trim_col=(0.93, 0.90, 0.84), cornice=True)
CASAS['Models/predio_apartamentos.glb'] = lambda M: predio(M, w=2.6, h=4.2, d=2.2, floors=4, wall='brick', wall_col=(0.86, 0.84, 0.80), trim_col=(0.93, 0.90, 0.84), cornice=True)
CASAS['Models/urban_details/abandoned_building.glb'] = lambda M: casa(M, w=2.4, h=2.6, d=2.0, wall='brick', wall_col=(0.72, 0.68, 0.64), roof_tex='roof', roof_col=(0.40, 0.38, 0.36), trim_col=(0.90, 0.88, 0.84), door_col=(0.48, 0.17, 0.13), abandoned=True, bushes=False)
CASAS['Models/sculta/house_block.glb'] = lambda M: casa(M, w=2.2, h=2.0, d=2.0, wall='stucco', wall_col=(0.90, 0.88, 0.84), roof_tex='roof', roof_col=(0.42, 0.30, 0.22), trim_col=(0.94, 0.93, 0.89), door_col=(0.48, 0.17, 0.13))
CASAS['Models/trailer_nino.glb'] = lambda M: trailer(M, w=3.0, h=1.5, d=1.4, color=(0.88, 0.86, 0.82), stripe=(0.28, 0.40, 0.52), awning=True)

# Lojas / comercio
CASAS['Models/acougue.glb'] = lambda M: loja(M, w=2.6, h=2.2, d=2.0, wall='stucco', wall_col=(0.94, 0.90, 0.82), awning_col=(0.72, 0.18, 0.18), sign_col=(0.55, 0.12, 0.12), trim_col=(0.93, 0.90, 0.84), door_col=(0.35, 0.22, 0.14))
CASAS['Models/adega.glb'] = lambda M: loja(M, w=2.4, h=2.2, d=2.0, wall='brick', wall_col=(0.78, 0.62, 0.46), awning_col=(0.40, 0.26, 0.18), sign_col=(0.30, 0.20, 0.12), trim_col=(0.93, 0.90, 0.84), door_col=(0.35, 0.22, 0.14))
CASAS['Models/bar_sinuca.glb'] = lambda M: loja(M, w=2.6, h=2.2, d=2.0, wall='brick', wall_col=(0.70, 0.66, 0.62), awning_col=(0.18, 0.22, 0.30), sign_col=(0.12, 0.16, 0.24), trim_col=(0.93, 0.90, 0.84), door_col=(0.35, 0.22, 0.14))
CASAS['Models/doceria.glb'] = lambda M: loja(M, w=2.4, h=2.2, d=2.0, wall='stucco', wall_col=(0.94, 0.86, 0.90), awning_col=(0.78, 0.30, 0.52), sign_col=(0.60, 0.22, 0.40), trim_col=(0.93, 0.90, 0.84), door_col=(0.35, 0.22, 0.14))
CASAS['Models/farmacia.glb'] = lambda M: loja(M, w=2.6, h=2.2, d=2.0, wall='stucco', wall_col=(0.94, 0.94, 0.92), awning_col=(0.22, 0.62, 0.34), sign_col=(0.18, 0.50, 0.28), trim_col=(0.93, 0.90, 0.84), door_col=(0.35, 0.22, 0.14))
CASAS['Models/lanchonete.glb'] = lambda M: loja(M, w=2.6, h=2.2, d=2.0, wall='stucco', wall_col=(0.96, 0.90, 0.78), awning_col=(0.84, 0.42, 0.16), sign_col=(0.70, 0.30, 0.12), trim_col=(0.93, 0.90, 0.84), door_col=(0.35, 0.22, 0.14))
CASAS['Models/laundry.glb'] = lambda M: loja(M, w=2.6, h=2.2, d=2.0, wall='stucco', wall_col=(0.86, 0.92, 0.96), awning_col=(0.22, 0.52, 0.72), sign_col=(0.18, 0.42, 0.60), trim_col=(0.93, 0.90, 0.84), door_col=(0.35, 0.22, 0.14))
CASAS['Models/livraria.glb'] = lambda M: loja(M, w=2.6, h=2.2, d=2.0, wall='brick', wall_col=(0.82, 0.76, 0.68), awning_col=(0.30, 0.22, 0.40), sign_col=(0.22, 0.16, 0.32), trim_col=(0.93, 0.90, 0.84), door_col=(0.35, 0.22, 0.14))
CASAS['Models/loja_marquise.glb'] = lambda M: loja(M, w=2.8, h=2.2, d=2.0, wall='stucco', wall_col=(0.92, 0.90, 0.86), awning_col=(0.30, 0.34, 0.40), sign_col=(0.22, 0.24, 0.30), trim_col=(0.93, 0.90, 0.84), door_col=(0.35, 0.22, 0.14), marquee=True)
CASAS['Models/mercadinho.glb'] = lambda M: loja(M, w=2.6, h=2.2, d=2.0, wall='stucco', wall_col=(0.94, 0.92, 0.84), awning_col=(0.84, 0.52, 0.16), sign_col=(0.70, 0.40, 0.12), trim_col=(0.93, 0.90, 0.84), door_col=(0.35, 0.22, 0.14))
CASAS['Models/mercado_banca.glb'] = lambda M: loja(M, w=2.6, h=2.2, d=2.0, wall='stucco', wall_col=(0.92, 0.90, 0.86), awning_col=(0.22, 0.42, 0.30), sign_col=(0.18, 0.34, 0.24), trim_col=(0.93, 0.90, 0.84), door_col=(0.35, 0.22, 0.14))
CASAS['Models/mercearia.glb'] = lambda M: loja(M, w=2.6, h=2.2, d=2.0, wall='stucco', wall_col=(0.94, 0.90, 0.78), awning_col=(0.78, 0.62, 0.18), sign_col=(0.62, 0.48, 0.12), trim_col=(0.93, 0.90, 0.84), door_col=(0.35, 0.22, 0.14))
CASAS['Models/perfumaria.glb'] = lambda M: loja(M, w=2.4, h=2.2, d=2.0, wall='stucco', wall_col=(0.96, 0.90, 0.94), awning_col=(0.62, 0.30, 0.52), sign_col=(0.50, 0.22, 0.42), trim_col=(0.93, 0.90, 0.84), door_col=(0.35, 0.22, 0.14))
CASAS['Models/oficina_mecanica.glb'] = lambda M: loja(M, w=3.0, h=2.4, d=2.4, wall='brick', wall_col=(0.78, 0.76, 0.74), style='galpao', awning_col=(0.84, 0.16, 0.16), sign_col=(0.70, 0.12, 0.12), trim_col=(0.93, 0.90, 0.84), door_col=(0.35, 0.22, 0.14))
CASAS['Models/lava_jato.glb'] = lambda M: loja(M, w=3.2, h=2.4, d=2.6, wall='stucco', wall_col=(0.88, 0.90, 0.94), style='galpao', awning_col=(0.22, 0.42, 0.72), sign_col=(0.18, 0.34, 0.60), trim_col=(0.93, 0.90, 0.84), door_col=(0.35, 0.22, 0.14))
CASAS['Models/garagem_smokeway.glb'] = lambda M: loja(M, w=3.0, h=2.4, d=2.6, wall='brick', wall_col=(0.78, 0.76, 0.74), style='galpao', awning_col=(0.55, 0.15, 0.12), sign_col=(0.45, 0.12, 0.10), trim_col=(0.93, 0.90, 0.84), door_col=(0.35, 0.22, 0.14))
CASAS['Models/urban_details/bodega.glb'] = lambda M: loja(M, w=2.2, h=2.0, d=1.8, wall='brick', wall_col=(0.78, 0.72, 0.66), awning_col=(0.55, 0.15, 0.12), sign_col=(0.45, 0.12, 0.10), trim_col=(0.93, 0.90, 0.84), door_col=(0.35, 0.22, 0.14))
CASAS['Models/sculta/shop_block.glb'] = lambda M: loja(M, w=2.4, h=2.2, d=2.0, wall='stucco', wall_col=(0.90, 0.88, 0.84), awning_col=(0.34, 0.36, 0.40), sign_col=(0.26, 0.28, 0.32), trim_col=(0.93, 0.90, 0.84), door_col=(0.35, 0.22, 0.14))

# comercio/
CASAS['Models/comercio/farmacia.glb'] = lambda M: loja(M, w=2.6, h=2.2, d=2.0, wall='stucco', wall_col=(0.94, 0.94, 0.92), awning_col=(0.22, 0.62, 0.34), sign_col=(0.18, 0.50, 0.28), trim_col=(0.93, 0.90, 0.84), door_col=(0.35, 0.22, 0.14))
CASAS['Models/comercio/lanchonete.glb'] = lambda M: loja(M, w=2.6, h=2.2, d=2.0, wall='stucco', wall_col=(0.96, 0.90, 0.78), awning_col=(0.84, 0.42, 0.16), sign_col=(0.70, 0.30, 0.12), trim_col=(0.93, 0.90, 0.84), door_col=(0.35, 0.22, 0.14))
CASAS['Models/comercio/livraria.glb'] = lambda M: loja(M, w=2.6, h=2.2, d=2.0, wall='brick', wall_col=(0.82, 0.76, 0.68), awning_col=(0.30, 0.22, 0.40), sign_col=(0.22, 0.16, 0.32), trim_col=(0.93, 0.90, 0.84), door_col=(0.35, 0.22, 0.14))
CASAS['Models/comercio/mercadinho.glb'] = lambda M: loja(M, w=2.6, h=2.2, d=2.0, wall='stucco', wall_col=(0.94, 0.92, 0.84), awning_col=(0.84, 0.52, 0.16), sign_col=(0.70, 0.40, 0.12), trim_col=(0.93, 0.90, 0.84), door_col=(0.35, 0.22, 0.14))
CASAS['Models/comercio/post_office.glb'] = lambda M: loja(M, w=2.6, h=2.2, d=2.0, wall='brick', wall_col=(0.88, 0.86, 0.84), awning_col=(0.22, 0.34, 0.62), sign_col=(0.18, 0.28, 0.52), trim_col=(0.93, 0.90, 0.84), door_col=(0.35, 0.22, 0.14))
CASAS['Models/comercio/supermarket.glb'] = lambda M: loja(M, w=3.4, h=2.6, d=2.8, wall='stucco', wall_col=(0.92, 0.90, 0.86), style='galpao', awning_col=(0.78, 0.18, 0.18), sign_col=(0.62, 0.12, 0.12), trim_col=(0.93, 0.90, 0.84), door_col=(0.35, 0.22, 0.14))
CASAS['Models/comercio/gas_station.glb'] = lambda M: posto(M, w=3.0, h=2.8, d=2.8, wall='stucco', wall_col=(0.92, 0.90, 0.86), trim_col=(0.93, 0.90, 0.84), awning_col=(0.92, 0.90, 0.88), awning_alt=(0.78, 0.18, 0.18))

# us_imports
CASAS['Models/us_imports/barbershop.glb'] = lambda M: loja(M, w=2.6, h=2.2, d=2.0, wall='brick', wall_col=(0.84, 0.78, 0.70), awning_col=(0.22, 0.30, 0.42), sign_col=(0.18, 0.24, 0.34), trim_col=(0.93, 0.90, 0.84), door_col=(0.35, 0.22, 0.14))
CASAS['Models/us_imports/convenience_store.glb'] = lambda M: loja(M, w=2.6, h=2.2, d=2.0, wall='stucco', wall_col=(0.90, 0.88, 0.84), awning_col=(0.78, 0.18, 0.18), sign_col=(0.62, 0.12, 0.12), trim_col=(0.93, 0.90, 0.84), door_col=(0.35, 0.22, 0.14))
CASAS['Models/us_imports/fast_food.glb'] = lambda M: loja(M, w=2.8, h=2.2, d=2.2, wall='stucco', wall_col=(0.96, 0.92, 0.80), awning_col=(0.84, 0.16, 0.16), sign_col=(0.70, 0.12, 0.12), trim_col=(0.93, 0.90, 0.84), door_col=(0.35, 0.22, 0.14))
CASAS['Models/us_imports/police_station.glb'] = lambda M: predio(M, w=3.2, h=3.0, d=2.6, floors=2, wall='brick', wall_col=(0.82, 0.80, 0.78), trim_col=(0.93, 0.90, 0.84), cornice=True)
CASAS['Models/us_imports/shopping_mall.glb'] = lambda M: predio(M, w=4.0, h=3.2, d=3.0, floors=2, wall='stucco', wall_col=(0.90, 0.88, 0.84), trim_col=(0.93, 0.90, 0.84), cornice=True)

# Especiais
CASAS['Models/bank.glb'] = lambda M: banco(M, w=3.2, h=2.2, d=2.2, wall='stucco', wall_col=(0.92, 0.90, 0.86), trim_col=(0.93, 0.90, 0.84), roof_col=(0.30, 0.30, 0.32), door_col=(0.32, 0.20, 0.14))
CASAS['Models/banheiro_publico.glb'] = lambda M: banheiro(M, w=2.2, h=2.0, d=1.6, wall='stucco', wall_col=(0.90, 0.88, 0.82), trim_col=(0.93, 0.90, 0.84), door_col=(0.25, 0.34, 0.52), door_col2=(0.55, 0.24, 0.28))
CASAS['Models/qg/banheiro.glb'] = lambda M: banheiro(M, w=2.0, h=2.0, d=1.6, wall='stucco', wall_col=(0.90, 0.88, 0.82), trim_col=(0.93, 0.90, 0.84), door_col=(0.25, 0.34, 0.52), door_col2=(0.55, 0.24, 0.28))
CASAS['Models/guiche_atendimento.glb'] = lambda M: guiche(M, w=1.6, h=1.9, d=1.5, wall='stucco', wall_col=(0.88, 0.84, 0.76), trim_col=(0.93, 0.90, 0.84), door_col=(0.35, 0.22, 0.14))
CASAS['Models/pedagio_damare.glb'] = lambda M: pedagio(M, w=1.78, h=1.88, d=0.85, wall='stucco', wall_col=(0.88, 0.84, 0.76), trim_col=(0.93, 0.90, 0.84))
CASAS['Models/estufa.glb'] = lambda M: estufa(M, w=1.55, h=1.5, d=1.95)
CASAS['Models/posto_combustivel.glb'] = lambda M: posto(M, w=2.8, h=2.8, d=2.6, wall='stucco', wall_col=(0.90, 0.88, 0.82), trim_col=(0.93, 0.90, 0.84), awning_col=(0.92, 0.90, 0.88), awning_alt=(0.78, 0.18, 0.18))
CASAS['Models/ambiente/posto_gasolina.glb'] = lambda M: posto(M, w=2.8, h=2.8, d=2.6, wall='stucco', wall_col=(0.90, 0.88, 0.82), trim_col=(0.93, 0.90, 0.84), awning_col=(0.92, 0.90, 0.88), awning_alt=(0.78, 0.18, 0.18))




def refaz_casas(paths=None):
    wanted = None
    if paths:
        wanted = set(os.path.relpath(p, REPO) if os.path.isabs(p) else p for p in paths)
    n = 0
    for rel, fn in CASAS.items():
        if wanted is not None and rel not in wanted:
            continue
        full = os.path.join(REPO, rel)
        M = Modelo()
        fn(M)
        M.salvar(full, os.path.splitext(os.path.basename(full))[0])
        n += 1
    print('Casas texturizadas:', n)


if __name__ == '__main__':
    if len(sys.argv) > 1 and sys.argv[1] == '--casas':
        refaz_casas()
    elif len(sys.argv) > 1:
        refaz_casas(sys.argv[1:])
    else:
        refaz_casas()
