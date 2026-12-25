"""Catalogo de casas e lojas detalhadas."""
from modelos_detalhados import Mesh
from gen_casas import casa_detalhada, loja_detalhada, escurecer, GLASS, MARCO, MADEIRA

MODELOS = {}


def reg(path, fn, tex='wall', tint=(1.0, 1.0, 1.0), rough=0.82, metal=0.05, **kw):
    MODELOS[path] = (fn, dict(texture=tex, tint=tint, roughness=rough, metallic=metal, **kw))


# ---------------------------------------------------------------- casas

def _casas():
    def m_house(nome, fn):
        return nome, fn

    def f(name, **kw):
        def fn():
            m = Mesh(name)
            casa_detalhada(m, **kw)
            return m
        return fn

    specs = {
        'american/colonial_victoria': dict(w=2.8, d=2.6, h=1.35, parede=(0.76, 0.78, 0.82), telhado=(0.24, 0.26, 0.31), porta_c=(0.32, 0.17, 0.12), persiana=(0.2, 0.28, 0.42), andares=2, varanda=True, flores=False),
        'american/cottage_varanda': dict(w=2.4, d=2.3, h=1.4, parede=(0.92, 0.87, 0.76), telhado=(0.64, 0.32, 0.22), porta_c=(0.42, 0.25, 0.15), persiana=(0.24, 0.44, 0.3), varanda=True, flores=True),
        'american/house_garagem': dict(w=3.0, d=2.5, h=1.45, parede=(0.86, 0.81, 0.71), telhado=(0.4, 0.3, 0.24), porta_c=(0.4, 0.26, 0.17), persiana=(0.35, 0.3, 0.25), garagem=True, flores=True),
        'american/house_suburbano': dict(w=2.7, d=2.4, h=1.4, parede=(0.9, 0.85, 0.75), telhado=(0.32, 0.3, 0.32), porta_c=(0.35, 0.2, 0.14), persiana=(0.3, 0.35, 0.42), garagem=True),
        'american/house_suburbano2': dict(w=2.9, d=2.5, h=1.45, parede=(0.83, 0.84, 0.8), telhado=(0.42, 0.28, 0.22), porta_c=(0.28, 0.16, 0.12), persiana=(0.42, 0.28, 0.22), varanda=True, torre=True),
        'colonial': dict(w=2.8, d=2.5, h=1.35, parede=(0.82, 0.76, 0.66), telhado=(0.3, 0.32, 0.36), porta_c=(0.36, 0.2, 0.12), persiana=(0.2, 0.3, 0.35), andares=2, varanda=True, flores=False),
        'cottage': dict(w=2.3, d=2.2, h=1.35, parede=(0.9, 0.86, 0.77), telhado=(0.55, 0.33, 0.25), porta_c=(0.42, 0.26, 0.16), persiana=(0.25, 0.42, 0.3), varanda=True, flores=True),
        'ranch': dict(w=3.2, d=2.4, h=1.4, parede=(0.86, 0.8, 0.68), telhado=(0.36, 0.28, 0.23), porta_c=(0.45, 0.3, 0.18), persiana=(0.3, 0.25, 0.2), varanda=True, eixo='x'),
        'casinha_colorida': dict(w=1.7, d=1.9, h=1.5, parede=(0.2, 0.7, 0.5), telhado=(0.1, 0.55, 0.68), porta_c=(0.6, 0.4, 0.2), marco=(0.1, 0.6, 0.7)),
        'casinha_estilo_antigo': dict(w=1.8, d=1.9, h=1.6, parede=(0.85, 0.75, 0.65), telhado=(0.7, 0.5, 0.45), porta_c=(0.45, 0.3, 0.2), marco=(0.8, 0.6, 0.5)),
        'casinha_favela': dict(w=1.5, d=1.7, h=1.4, parede=(0.9, 0.4, 0.1), telhado=(0.8, 0.5, 0.2), porta_c=(0.4, 0.25, 0.15), marco=(0.7, 0.3, 0.1), flores=False),
        'casinha_madeira': dict(w=1.8, d=1.9, h=1.5, parede=(0.6, 0.4, 0.2), telhado=(0.45, 0.3, 0.15), porta_c=(0.35, 0.22, 0.12), marco=(0.5, 0.3, 0.1), flores=False),
        'casinha_media': dict(w=1.9, d=2.0, h=1.7, parede=(0.9, 0.8, 0.7), telhado=(0.8, 0.7, 0.6), porta_c=(0.5, 0.35, 0.25), marco=(0.7, 0.6, 0.5)),
        'casinha_pequena': dict(w=1.4, d=1.5, h=1.3, parede=(0.8, 0.8, 0.8), telhado=(0.7, 0.7, 0.7), porta_c=(0.45, 0.35, 0.3), marco=(0.7, 0.7, 0.7)),
        'casinha_popular_01': dict(w=1.7, d=1.8, h=1.5, parede=(0.8, 0.6, 0.4), telhado=(0.7, 0.5, 0.3), porta_c=(0.45, 0.3, 0.2), marco=(0.6, 0.4, 0.3)),
        'casinha_popular_02': dict(w=1.7, d=1.8, h=1.6, parede=(0.7, 0.5, 0.3), telhado=(0.6, 0.4, 0.25), porta_c=(0.4, 0.28, 0.18), marco=(0.6, 0.4, 0.3)),
        'casinha_simples': dict(w=1.6, d=1.7, h=1.4, parede=(0.95, 0.9, 0.85), telhado=(0.9, 0.85, 0.8), porta_c=(0.5, 0.38, 0.28), marco=(0.85, 0.8, 0.8)),
        'casinha_varanda': dict(w=1.8, d=1.9, h=1.5, parede=(0.7, 0.5, 0.4), telhado=(0.65, 0.42, 0.35), porta_c=(0.42, 0.28, 0.2), marco=(0.6, 0.4, 0.3), varanda=True),
    }
    for rel, kw in specs.items():
        reg(rel, f(rel.split('/')[-1], **kw))


_casas()


# ---------------------------------------------------------------- lojas

def _lojas():
    def f(name, **kw):
        def fn():
            m = Mesh(name)
            loja_detalhada(m, **kw)
            return m
        return fn

    specs = {
        'urban_details/bodega': dict(w=2.7, d=2.1, h=1.7, parede=(0.66, 0.45, 0.33), letreiro_c=(0.88, 0.66, 0.18), toldo_a=(0.2, 0.42, 0.28), toldo_b=(0.9, 0.88, 0.8), barras=True, extra='crates', andar_topo=True, parede_topo=(0.6, 0.48, 0.38)),
        'urban_details/abandoned_building': None,
        'comercio/supermarket': dict(w=4.2, d=3.0, h=2.1, parede=(0.88, 0.86, 0.8), letreiro_c=(0.88, 0.22, 0.18), toldo=False, toldo_a=(0.2, 0.4, 0.6), toldo_b=(1, 1, 1), extra='crates', placa_w=2.4, letreiro_txt=(1.0, 0.95, 0.85)),
        'comercio/laundry': dict(w=2.8, d=2.0, h=1.65, parede=(0.74, 0.85, 0.9), letreiro_c=(0.18, 0.52, 0.85), toldo_a=(0.18, 0.5, 0.85), toldo_b=(0.96, 0.97, 0.98), andar_topo=True, parede_topo=(0.8, 0.8, 0.78)),
        'laundry': dict(w=2.8, d=2.0, h=1.65, parede=(0.74, 0.85, 0.9), letreiro_c=(0.18, 0.52, 0.85), toldo_a=(0.18, 0.5, 0.85), toldo_b=(0.96, 0.97, 0.98)),
        'comercio/post_office': dict(w=2.9, d=2.2, h=1.7, parede=(0.85, 0.82, 0.74), letreiro_c=(0.2, 0.35, 0.65), toldo_a=(0.72, 0.2, 0.2), toldo_b=(0.95, 0.93, 0.88), andar_topo=True, parede_topo=(0.82, 0.8, 0.74)),
        'post_office': dict(w=2.9, d=2.2, h=1.7, parede=(0.85, 0.82, 0.74), letreiro_c=(0.2, 0.35, 0.65), toldo_a=(0.72, 0.2, 0.2), toldo_b=(0.95, 0.93, 0.88)),
        'comercio/farmacia': dict(w=2.7, d=2.1, h=1.7, parede=(0.9, 0.93, 0.9), letreiro_c=(0.18, 0.72, 0.42), toldo_a=(0.18, 0.68, 0.42), toldo_b=(0.95, 0.97, 0.95), extra='cruz', andar_topo=True),
        'farmacia': dict(w=2.7, d=2.1, h=1.7, parede=(0.9, 0.93, 0.9), letreiro_c=(0.18, 0.72, 0.42), toldo_a=(0.18, 0.68, 0.42), toldo_b=(0.95, 0.97, 0.95), extra='cruz'),
        'comercio/lanchonete': dict(w=2.8, d=2.0, h=1.65, parede=(0.86, 0.64, 0.3), letreiro_c=(0.88, 0.2, 0.15), toldo_a=(0.85, 0.2, 0.15), toldo_b=(0.95, 0.92, 0.84), extra='burger', andar_topo=True, parede_topo=(0.8, 0.72, 0.62)),
        'lanchonete': dict(w=2.8, d=2.0, h=1.65, parede=(0.86, 0.64, 0.3), letreiro_c=(0.88, 0.2, 0.15), toldo_a=(0.85, 0.2, 0.15), toldo_b=(0.95, 0.92, 0.84), extra='burger'),
        'comercio/livraria': dict(w=2.6, d=2.1, h=1.7, parede=(0.44, 0.34, 0.42), letreiro_c=(0.76, 0.6, 0.24), toldo_a=(0.46, 0.2, 0.4), toldo_b=(0.9, 0.85, 0.74), andar_topo=True, parede_topo=(0.56, 0.46, 0.52)),
        'livraria': dict(w=2.6, d=2.1, h=1.7, parede=(0.44, 0.34, 0.42), letreiro_c=(0.76, 0.6, 0.24), toldo_a=(0.46, 0.2, 0.4), toldo_b=(0.9, 0.85, 0.74)),
        'comercio/mercadinho': dict(w=2.5, d=1.9, h=1.6, parede=(0.78, 0.72, 0.54), letreiro_c=(0.9, 0.54, 0.15), toldo_a=(0.85, 0.5, 0.12), toldo_b=(0.95, 0.93, 0.85), extra='crates'),
        'mercadinho': dict(w=2.5, d=1.9, h=1.6, parede=(0.78, 0.72, 0.54), letreiro_c=(0.9, 0.54, 0.15), toldo_a=(0.85, 0.5, 0.12), toldo_b=(0.95, 0.93, 0.85), extra='crates'),
        'mercearia': dict(w=2.4, d=1.9, h=1.6, parede=(0.8, 0.7, 0.54), letreiro_c=(0.3, 0.55, 0.3), toldo_a=(0.3, 0.55, 0.3), toldo_b=(0.94, 0.92, 0.84), extra='crates'),
        'doceria': dict(w=2.3, d=1.9, h=1.6, parede=(0.95, 0.8, 0.82), letreiro_c=(0.8, 0.3, 0.5), toldo_a=(0.85, 0.4, 0.55), toldo_b=(1, 1, 1), extra='flores'),
        'perfumaria': dict(w=2.3, d=1.9, h=1.6, parede=(0.9, 0.85, 0.95), letreiro_c=(0.55, 0.35, 0.75), toldo_a=(0.55, 0.35, 0.75), toldo_b=(0.97, 0.95, 1.0), extra='flores'),
        'acougue': dict(w=2.4, d=1.9, h=1.6, parede=(0.9, 0.85, 0.82), letreiro_c=(0.74, 0.15, 0.15), toldo_a=(0.7, 0.14, 0.14), toldo_b=(0.95, 0.93, 0.88), extra='carne'),
        'urban_details/loteria': dict(w=1.9, d=1.5, h=2.0, parede=(0.26, 0.32, 0.24), letreiro_c=(0.95, 0.75, 0.1), toldo_a=(0.12, 0.45, 0.24), toldo_b=(0.95, 0.9, 0.5), extra='neon', toldo=True),
        'urban_details/neon_24h': dict(w=2.4, d=1.8, h=2.1, parede=(0.2, 0.2, 0.26), letreiro_c=(1.0, 0.25, 0.72), toldo_a=(0.16, 0.16, 0.2), toldo_b=(0.9, 0.2, 0.6), extra='neon', andar_topo=True, parede_topo=(0.36, 0.3, 0.34), toldo=True),
    }
    for rel, kw in specs.items():
        if kw is None:
            continue
        reg(rel, f(rel.split('/')[-1], **kw), tex='wall')

    # eateries with neon em item
    reg('urban_details/hot_dog_vendor', None)  # tratado em especiais


_lojas()
