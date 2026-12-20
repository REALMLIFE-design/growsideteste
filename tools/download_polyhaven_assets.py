#!/usr/bin/env python3
"""Baixa assets CC0 do Poly Haven para o GROWSIDE.

Modelos semirrealistas (glTF 1k) vao para Models/polyhaven/<id>/
Texturas PBR (JPG 1k: diffuse, normal GL, rough) vao para Textures/

Licenca: CC0 (dominio publico) - https://polyhaven.com/license
Uso comercial permitido, sem atribuicao obrigatoria.
"""

import json
import os
import urllib.request

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
API = "https://api.polyhaven.com/files/{}"

MODELS = [
    "street_lamp_01",
    "concrete_road_barrier",
    "metal_trash_can",
    "wooden_crate_01",
    "cardboard_box_01",
    "painted_wooden_bench",
]

TEXTURES = [
    "asphalt_02",
    "chipped_concrete",
    "painted_brick",
    "clay_roof_tiles",
    "dirt",
]

MAP_KEYS = ["Diffuse", "nor_gl", "arm", "Rough"]


def open_url(url, timeout):
    req = urllib.request.Request(url, headers={"User-Agent": "curl/8.0"})
    return urllib.request.urlopen(req, timeout=timeout)


def fetch_json(url):
    with open_url(url, 30) as r:
        return json.load(r)


def download(url, dest):
    os.makedirs(os.path.dirname(dest), exist_ok=True)
    if os.path.exists(dest):
        return
    with open_url(url, 60) as r, open(dest, "wb") as f:
        f.write(r.read())
    print("  ok", os.path.relpath(dest, REPO))


def download_model(asset_id):
    print("MODEL", asset_id)
    files = fetch_json(API.format(asset_id))
    base = os.path.join(REPO, "Models", "polyhaven", asset_id)
    gltf_url = files["gltf"]["1k"]["gltf"]["url"]
    gltf_path = os.path.join(base, f"{asset_id}_1k.gltf")
    download(gltf_url, gltf_path)

    with open(gltf_path) as f:
        gltf = json.load(f)

    gltf_base = gltf_url.rsplit("/", 1)[0]
    for buf in gltf.get("buffers", []):
        uri = buf.get("uri", "")
        if uri.startswith("http"):
            continue
        download(gltf_base + "/" + uri, os.path.join(base, uri))

    by_name = {}
    for key in MAP_KEYS:
        info = files.get(key, {}).get("1k", {}).get("jpg")
        if info:
            by_name[os.path.basename(info["url"])] = info["url"]

    include = files.get("gltf", {}).get("1k", {}).get("gltf", {}).get("include", {})
    for path, info in include.items():
        if isinstance(info, dict) and info.get("url"):
            by_name[os.path.basename(path)] = info["url"]

    for img in gltf.get("images", []):
        uri = img.get("uri", "")
        name = os.path.basename(uri)
        url = by_name.get(name)
        if not url:
            print("  ATTENTION: textura não encontrada na API:", name)
            continue
        download(url, os.path.join(base, uri))


def download_texture(asset_id):
    print("TEXTURE", asset_id)
    files = fetch_json(API.format(asset_id))
    for key in ["Diffuse", "nor_gl", "Rough"]:
        info = files.get(key, {}).get("1k", {}).get("jpg")
        if info:
            download(info["url"], os.path.join(REPO, "Textures", os.path.basename(info["url"])))


def main():
    for asset_id in MODELS:
        download_model(asset_id)
    for asset_id in TEXTURES:
        download_texture(asset_id)
    print("Done.")


if __name__ == "__main__":
    main()
