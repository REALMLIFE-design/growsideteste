"""Validacao dos GLBs gerados: cabecalho, chunks, acessores e contagem de triangulos."""
import glob
import json
import os
import struct

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
MODELS = os.path.join(ROOT, 'Models')


def validar(verbose=False):
    ok = bad = 0
    total_tris = 0
    max_tris = 0
    max_rel = ''
    erros = []
    for f in sorted(glob.glob(os.path.join(MODELS, '**', '*.glb'), recursive=True)):
        rel = os.path.relpath(f, MODELS)
        b = open(f, 'rb').read()
        try:
            if len(b) < 20 or b[:4] != b'glTF':
                raise ValueError('nao e GLB binario')
            ver, total = struct.unpack('<II', b[4:12])
            if total != len(b):
                raise ValueError('tamanho do cabecalho %d != arquivo %d' % (total, len(b)))
            jl, jt = struct.unpack('<I4s', b[12:20])
            if jt != b'JSON':
                raise ValueError('chunk JSON invalido')
            js = json.loads(b[20:20 + jl])
            off = 20 + jl
            bins = b''
            while off + 8 <= len(b):
                cl, ct = struct.unpack('<I4s', b[off:off + 8])
                data = b[off + 8:off + 8 + cl]
                if ct == b'BIN\x00':
                    bins = data
                off += 8 + cl
            if off != len(b):
                raise ValueError('chunks fora de alinhamento')
            tris = 0
            for prim in js['meshes'][0]['primitives']:
                a = js['accessors']
                n = a[prim['attributes']['POSITION']]['count']
                for key in ('POSITION',):
                    if prim['attributes'].get(key, 99999) >= len(a):
                        raise ValueError('acessor invalido')
                ai = a[prim['indices']]
                tris += ai['count'] // 3
                if 'materials' in js and prim['material'] >= len(js['materials']):
                    raise ValueError('material invalido')
            for img in js.get('images', []):
                bv = js['bufferViews'][img['bufferView']]
                if bv['byteOffset'] + bv['byteLength'] > len(bins):
                    raise ValueError('imagem fora do buffer')
                if bins[bv['byteOffset']:bv['byteOffset'] + 8] != b'\x89PNG\r\n\x1a\n':
                    raise ValueError('textura nao e PNG')
            if tris <= 0:
                raise ValueError('sem triangulos')
            if tris > 120000:
                raise ValueError('acima de 120000 triangulos: %d' % tris)
            ok += 1
            total_tris += tris
            if tris > max_tris:
                max_tris = tris
                max_rel = rel
            if verbose:
                print('OK %-45s tris=%d mats=%d' % (rel, tris, len(js['meshes'][0]['primitives'])))
        except Exception as e:
            bad += 1
            erros.append((rel, str(e)))
    print('GLBs validos: %d | invalidos: %d | triangulos totais: %d | max: %d (%s)' % (ok, bad, total_tris, max_tris, max_rel))
    for rel, e in erros[:40]:
        print('  INVALIDO', rel, '->', e)
    return bad == 0


if __name__ == '__main__':
    validar(verbose=True)
