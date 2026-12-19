import json
import struct
import math
import glob

for path in sorted(glob.glob('Models/*.glb')):
    blob = open(path, 'rb').read()
    magic, ver, total = struct.unpack_from('<III', blob, 0)
    assert magic == 0x46546C67, path
    jlen, jtype = struct.unpack_from('<II', blob, 12)
    g = json.loads(blob[20:20 + jlen])
    blen, btype = struct.unpack_from('<II', blob, 20 + jlen)
    bin_data = blob[20 + jlen + 8:20 + jlen + 8 + blen]
    prim = g['meshes'][0]['primitives'][0]
    acc = g['accessors']
    n = acc[0]['count']
    pos_off = g['bufferViews'][0]['byteOffset']
    idx_off = g['bufferViews'][3]['byteOffset']
    pos = [struct.unpack_from('<fff', bin_data, pos_off + 12 * i) for i in range(n)]
    nidx = acc[3]['count']
    idx = [struct.unpack_from('<H', bin_data, idx_off + 2 * i)[0] for i in range(nidx)]
    mn = acc[0]['min']
    mx = acc[0]['max']
    tam = ' '.join('%0.2f' % (mx[i] - mn[i]) for i in range(3))
    degenerate = 0
    for t in range(0, nidx, 3):
        a, b, c = pos[idx[t]], pos[idx[t + 1]], pos[idx[t + 2]]
        e1 = [b[i] - a[i] for i in range(3)]
        e2 = [c[i] - a[i] for i in range(3)]
        cr = (e1[1] * e2[2] - e1[2] * e2[1],
              e1[2] * e2[0] - e1[0] * e2[2],
              e1[0] * e2[1] - e1[1] * e2[0])
        if sum(v * v for v in cr) < 1e-12:
            degenerate += 1
    print(path, 'verts', n, 'tris', nidx // 3, 'tam', tam, 'degenerados', degenerate)
