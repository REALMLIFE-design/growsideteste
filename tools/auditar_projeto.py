#!/usr/bin/env python3
"""Auditoria do projeto inteiro: procura referencias quebradas em cenas,
recursos e configuracoes. Nao altera nada - so reporta."""
import os
import re
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
os.chdir(RAIZ)
problemas = []


def ler(p):
    try:
        return open(p, encoding="utf-8", errors="ignore").read()
    except Exception:
        return ""


# ---------- cenas e recursos de texto ----------
def auditar_tscn(p):
    s = ler(p)
    ext = set()
    sub = set()
    paths = set()
    parents = set()
    for linha in s.split("\n"):
        if linha.startswith("[ext_resource"):
            m = re.search(r'(?<![\w])id="([^"]+)"', linha)
            if m:
                ext.add(m.group(1))
            mp = re.search(r'path="res://([^"]+)"', linha)
            if mp and not os.path.exists(mp.group(1)):
                problemas.append(f"{p}: ext_resource aponta para arquivo inexistente: {mp.group(1)}")
        elif linha.startswith("[sub_resource"):
            m = re.search(r'(?<![\w])id="([^"]+)"', linha)
            if m:
                sub.add(m.group(1))
        elif linha.startswith("[node"):
            mn = re.match(r'\[node name="([^"]+)"', linha)
            mp = re.search(r'parent="([^"]*)"', linha)
            if mn:
                nome = mn.group(1)
                parent = mp.group(1) if mp else "."
                if parent not in ("", "."):
                    parents.add(parent)
                    caminho = parent + "/" + nome
                else:
                    caminho = nome
                paths.add(caminho)
            mi = re.search(r'instance=ExtResource\("([^"]+)"\)', linha)
            if mi and mi.group(1) not in ext:
                problemas.append(f"{p}: instancia ExtResource desconhecido: {mi.group(1)}")
        elif linha.startswith("[connection"):
            mf = re.search(r'from="([^"]+)"', linha)
            if mf:
                parents.add(mf.group(1))
    for u in set(re.findall(r"ExtResource\(\"([^\"]+)\"\)", s)):
        if u not in ext:
            problemas.append(f"{p}: usa ExtResource indefinido: {u}")
    for u in set(re.findall(r"SubResource\(\"([^\"]+)\"\)", s)):
        if u not in sub:
            problemas.append(f"{p}: usa SubResource indefinido: {u}")
    for par in parents:
        if par not in paths and not any(x.startswith(par + "/") for x in paths):
            problemas.append(f"{p}: parent/conexao aponta para node inexistente: {par}")


def auditar_tres(p):
    s = ler(p)
    if not s.strip().startswith("[gd_resource"):
        return
    tem_secao = re.search(r"^\[(resource|sub_resource)", s, re.M) is not None
    if not tem_secao:
        for linha in s.split("\n")[1:]:
            t = linha.strip()
            if t and not t.startswith("[") and "=" in t:
                problemas.append(f"{p}: propriedades fora de [resource] (arquivo invalido)")
                break
    for mp in re.finditer(r'path="res://([^"]+)"', s):
        if not os.path.exists(mp.group(1)):
            problemas.append(f"{p}: referencia arquivo inexistente: {mp.group(1)}")


def auditar_gd(p):
    s = ler(p)
    if not s.strip():
        problemas.append(f"{p}: script vazio")
        return
    # referencias res:// que apontam para arquivos inexistentes
    for m in re.finditer(r'(?:preload|load)\("res://([^"]+)"\)', s):
        if not os.path.exists(m.group(1)):
            problemas.append(f"{p}: carrega recurso inexistente: {m.group(1)}")


# ---------- projeto ----------
def auditar_projeto():
    s = ler("project.godot")
    secao = ""
    for linha in s.split("\n"):
        if linha.startswith("["):
            secao = linha.strip("[]")
        m = re.match(r'([\w/]+)="\*?res://([^"]+)"', linha)
        if m and secao == "autoload":
            if not os.path.exists(m.group(2)):
                problemas.append(f"project.godot: autoload {m.group(1)} aponta para {m.group(2)} inexistente")
        m = re.match(r'config/icon="res://([^"]+)"', linha)
        if m and not os.path.exists(m.group(1)):
            problemas.append(f"project.godot: icone inexistente: {m.group(1)}")
        m = re.match(r'boot_splash/image="res://([^"]+)"', linha)
        if m and not os.path.exists(m.group(1)):
            problemas.append(f"project.godot: splash inexistente: {m.group(1)}")


def main():
    auditar_projeto()
    n_tscn = n_tres = n_gd = 0
    for root, dirs, files in os.walk("."):
        if ".git" in root or ".godot" in root:
            continue
        for fn in files:
            p = os.path.join(root, fn)
            if fn.endswith(".tscn"):
                auditar_tscn(p)
                n_tscn += 1
            elif fn.endswith(".tres"):
                auditar_tres(p)
                n_tres += 1
            elif fn.endswith(".gd"):
                auditar_gd(p)
                n_gd += 1
    print(f"auditados: {n_tscn} cenas, {n_tres} recursos, {n_gd} scripts")
    print(f"problemas encontrados: {len(problemas)}")
    for pr in problemas[:60]:
        print("  -", pr)
    if len(problemas) > 60:
        print(f"  ... e mais {len(problemas) - 60}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
