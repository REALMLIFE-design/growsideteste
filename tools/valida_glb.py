"""Valida os GLB de Models/ (cabecalho, geometria e triangulos degenerados)."""
import glob
import json
import struct

TIPOS = {5120: 'b', 5121: 'B', 5122: 'h', 5123: 'H', 5125: 'I', 5126: 'f'}
TAM = {5120: 1, 5121: 1, 5122: 2, 5123: 2, 5125: 4, 5126: 4}
NCOMP = {'SCALAR': 1, 'VEC2': 2, 'VEC3': 3, 'VEC4': 4, 'MAT4': 16}


def ler_acessorio(g, bin_data, i):
    acc = g['accessors'][i]
    bv = g['bufferViews'][acc['bufferView']]
    fmt = TIPOS[acc['componentType']]
    n = NCOMP[acc['type']]
    off = bv.get('byteOffset', 0) + acc.get('byteOffset', 0)
    stride = bv.get('byteStride', TAM[acc['componentType']] * n)
    out = []
    for k in range(acc['count']):
        vals = struct.unpack_from('<' + fmt * n, bin_data, off + k * stride)
        out.append(vals if n > 1 else vals[0])
    return out, acc


def main():
    for path in sorted(glob.glob('Models/*.glb')):
        blob = open(path, 'rb').read()
        magic, ver, total = struct.unpack_from('<III', blob, 0)
        assert magic == 0x46546C67, path
        assert total == len(blob), f'{path}: tamanho do cabecalho {total} != arquivo {len(blob)}'
        jlen, jtype = struct.unpack_from('<II', blob, 12)
        g = json.loads(blob[20:20 + jlen])
        blen, btype = struct.unpack_from('<II', blob, 20 + jlen)
        bin_data = blob[20 + jlen + 8:20 + jlen + 8 + blen]
        verts = tris = degenerate = 0
        minp = [1e9] * 3
        maxp = [-1e9] * 3
        for mesh in g.get('meshes', []):
            for prim in mesh.get('primitives', []):
                attrs = prim.get('attributes', {})
                if 'POSITION' not in attrs or prim.get('mode', 4) != 4:
                    continue
                pos, acc = ler_acessorio(g, bin_data, attrs['POSITION'])
                if 'min' in acc:
                    minp = acc['min']
                    maxp = acc['max']
                verts += len(pos)
                if 'indices' in prim:
                    idx = ler_acessorio(g, bin_data, prim['indices'])[0]
                else:
                    idx = list(range(len(pos)))
                nidx = len(idx)
                tris += nidx // 3
                for t in range(0, nidx - 2, 3):
                    a, b, c = pos[idx[t]], pos[idx[t + 1]], pos[idx[t + 2]]
                    e1 = [b[i] - a[i] for i in range(3)]
                    e2 = [c[i] - a[i] for i in range(3)]
                    cr = (e1[1] * e2[2] - e1[2] * e2[1],
                          e1[2] * e2[0] - e1[0] * e2[2],
                          e1[0] * e2[1] - e1[1] * e2[0])
                    if sum(v * v for v in cr) < 1e-12:
                        degenerate += 1
        tam = ' '.join('%0.2f' % (maxp[i] - minp[i]) for i in range(3))
        print(path, 'verts', verts, 'tris', tris, 'tam', tam, 'degenerados', degenerate)


if __name__ == '__main__':
    main()
