#!/usr/bin/env python3
"""Remove triangulos degenerados (area zero) de todos os GLB (recursivo).

Preserva materiais, texturas, atributos e estrutura; apenas reescreve os
indices descartando triangulos com area nula.
"""
import glob
import json
import math
import os
import struct
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

FMT = {5120: 'b', 5121: 'B', 5122: 'h', 5123: 'H', 5125: 'I', 5126: 'f'}
CSIZE = {5120: 1, 5121: 1, 5122: 2, 5123: 2, 5125: 4, 5126: 4}
TCOUNT = {'SCALAR': 1, 'VEC2': 2, 'VEC3': 3, 'VEC4': 4,
          'MAT2': 4, 'MAT3': 9, 'MAT4': 16}


def read_glb(path):
    data = open(path, 'rb').read()
    magic, ver, total = struct.unpack_from('<III', data, 0)
    if magic != 0x46546C67:
        return None
    jlen, jtype = struct.unpack_from('<II', data, 12)
    g = json.loads(data[20:20 + jlen])
    blen, btype = struct.unpack_from('<II', data, 20 + jlen)
    bin_data = data[20 + jlen + 8:20 + jlen + 8 + blen]
    return g, bin_data


def read_accessor(g, bin_data, idx):
    acc = g['accessors'][idx]
    bv = g['bufferViews'][acc['bufferView']]
    comp = acc['componentType']
    n = TCOUNT[acc['type']]
    size = CSIZE[comp]
    stride = bv.get('byteStride', size * n)
    off = bv.get('byteOffset', 0) + acc.get('byteOffset', 0)
    fmt = FMT[comp]
    out = []
    for k in range(acc['count']):
        tup = struct.unpack_from('<' + fmt * n, bin_data, off + k * stride)
        out.append(tup)
    return out, acc, bv


def write_accessor_bytes(acc, values):
    comp = acc['componentType']
    n = TCOUNT[acc['type']]
    fmt = FMT[comp]
    return b''.join(struct.pack('<' + fmt * n, *v) for v in values)


def cross_mag(a, b, c):
    e1 = (b[0] - a[0], b[1] - a[1], b[2] - a[2])
    e2 = (c[0] - a[0], c[1] - a[1], c[2] - a[2])
    cr = (e1[1] * e2[2] - e1[2] * e2[1],
          e1[2] * e2[0] - e1[0] * e2[2],
          e1[0] * e2[1] - e1[1] * e2[0])
    return math.sqrt(cr[0] ** 2 + cr[1] ** 2 + cr[2] ** 2)


def clean_path(path):
    res = read_glb(path)
    if res is None:
        return False
    g, bin_data = res

    # identify index accessors of triangle primitives
    marked = set()
    prim_pos = {}  # index_accessor -> position_accessor
    for mesh in g.get('meshes', []):
        for prim in mesh.get('primitives', []):
            if prim.get('mode', 4) != 4:
                continue
            if 'indices' not in prim:
                continue
            ia = prim['indices']
            marked.add(ia)
            attrs = prim.get('attributes', {})
            if 'POSITION' in attrs:
                prim_pos[ia] = attrs['POSITION']

    # read all accessors data
    acc_data = []
    for i in range(len(g['accessors'])):
        vals, acc, bv = read_accessor(g, bin_data, i)
        acc_data.append((vals, acc))

    # filter degenerate triangles
    changed = False
    for ia in marked:
        if ia not in prim_pos:
            continue
        pa = prim_pos[ia]
        pos_vals = acc_data[pa][0]
        idx_vals = acc_data[ia][0]
        comp = g['accessors'][ia]['componentType']
        # flatten to scalars
        flat = [v[0] if isinstance(v, tuple) else v for v in idx_vals]
        new_flat = []
        removed = 0
        for t in range(0, len(flat) - 2, 3):
            a = pos_vals[flat[t]]
            b = pos_vals[flat[t + 1]]
            c = pos_vals[flat[t + 2]]
            # ensure 3 floats
            a = (a[0], a[1], a[2]); b = (b[0], b[1], b[2]); c = (c[0], c[1], c[2])
            if cross_mag(a, b, c) < 1e-6:
                removed += 1
                continue
            new_flat.extend([flat[t], flat[t + 1], flat[t + 2]])
        # keep trailing if any
        rem = len(flat) % 3
        if rem:
            new_flat.extend(flat[-rem:])
        if removed > 0:
            changed = True
            # rebuild tuples
            nct = TCOUNT[g['accessors'][ia]['type']]
            new_vals = [tuple([x] + [0] * (nct - 1)) if False else (x,) for x in new_flat]
            # Actually store as 1-tuple for SCALAR
            new_vals = [(x,) for x in new_flat]
            acc_data[ia] = (new_vals, acc_data[ia][1])
            g['accessors'][ia]['count'] = len(new_flat)

    if not changed:
        return False

    # rebuild buffer: one bufferView per accessor
    new_buffer_views = []
    new_bin = bytearray()
    for i in range(len(g['accessors'])):
        vals, acc = acc_data[i]
        raw = write_accessor_bytes(acc, vals)
        # align to 4
        while len(new_bin) % 4:
            new_bin.append(0)
        bv = {'buffer': 0, 'byteOffset': len(new_bin), 'byteLength': len(raw)}
        # preserve stride? tightly packed; omit byteStride
        new_buffer_views.append(bv)
        new_bin.extend(raw)
        g['accessors'][i]['bufferView'] = i
        g['accessors'][i]['byteOffset'] = 0

    g['bufferViews'] = new_buffer_views
    g['buffers'][0]['byteLength'] = len(new_bin) + ((4 - len(new_bin) % 4) % 4)

    # write GLB
    js = json.dumps(g, separators=(',', ':')).encode('utf-8')
    # pad json to 4 with space
    while len(js) % 4:
        js += b' '
    bin_data = bytes(new_bin)
    while len(bin_data) % 4:
        bin_data += b'\x00'
    total = 12 + 8 + len(js) + 8 + len(bin_data)
    out = b'glTF' + struct.pack('<II', 2, total)
    out += struct.pack('<II', len(js), 0x4E4F534A) + js
    out += struct.pack('<II', len(bin_data), 0x004E4942) + bin_data
    with open(path, 'wb') as f:
        f.write(out)
    return True


def main():
    paths = sorted(glob.glob(os.path.join(REPO, 'Models/**/*.glb'), recursive=True))
    n = 0
    for p in paths:
        if clean_path(p):
            n += 1
    print('limpos:', n, 'de', len(paths))


if __name__ == '__main__':
    main()
