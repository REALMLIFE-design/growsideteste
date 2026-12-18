"""Cria os arquivos .import dos GLBs em Models/ com generate/physics=true,
no mesmo padrao dos assets da City/. O hash de destino e md5 do path res://.
Uids sao gerados deterministicos por arquivo (Godot corrige se precisar)."""

import hashlib
import glob
import os

MODELO_PARAMS = '''[remap]

importer="scene"
importer_version=1
type="PackedScene"
uid="{uid}"
path="res://.godot/imported/{arq}-{md5}.scn"

[deps]

source_file="res://Models/{arq}"
dest_files=["res://.godot/imported/{arq}-{md5}.scn"]

[params]

nodes/root_type=""
nodes/root_name=""
nodes/apply_root_scale=true
nodes/root_scale=1.0
nodes/import_as_skeleton_bones=false
nodes/use_node_type_suffixes=true
meshes/ensure_tangents=true
meshes/generate_lods=true
meshes/create_shadow_meshes=true
meshes/light_baking=1
meshes/lightmap_texel_size=0.2
meshes/force_disable_compression=false
skins/use_named_skins=true
animation/import=true
animation/fps=30
animation/trimming=false
animation/remove_immutable_tracks=true
animation/import_rest_as_RESET=false
import_script/path=""
_subresources={{
"nodes": {{
"PATH:{nome_no}": {{
"generate/physics": true
}}
}}
}}
gltf/naming_version=1
gltf/embedded_image_handling=1
'''

ALFABETO = 'abcdefghijklmnopqrstuvwxyz0123456789'

for caminho in sorted(glob.glob('Models/*.glb')):
    arq = os.path.basename(caminho)
    nome_no = arq[:-4]
    md5 = hashlib.md5(('res://Models/' + arq).encode()).hexdigest()
    seed = int(md5[:8], 16)
    chars = []
    for i in range(13):
        seed = (seed * 1103515245 + 12345) & 0x7FFFFFFF
        chars.append(ALFABETO[seed % len(ALFABETO)])
    uid = 'uid://' + ''.join(chars)
    conteudo = MODELO_PARAMS.format(uid=uid, arq=arq, md5=md5, nome_no=nome_no)
    destino = caminho + '.import'
    existe_fisica = False
    if os.path.exists(destino):
        existe_fisica = 'generate/physics' in open(destino).read()
    open(destino, 'w').write(conteudo)
    print(arq, 'uid', uid, '(ja tinha)' if existe_fisica else 'criado')
