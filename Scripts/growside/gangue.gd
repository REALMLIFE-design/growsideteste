extends Node
class_name Gangue

## Smoke Way crew: staff with personality, not just buff bots.
## robo de buff. Cada papel muda o jogo de verdade:
## - vendedor: acelera a venda passiva do ponto
## - olheiro: reduz o Calor que a venda gera (max 2 fazem efeito)
## - cuidador: produz brisa sozinho, do rocado

const FICHAS := {
    "Big Tony": {
        "papel": "vendedor",
        "custo": 250,
        "idade": 19,
        "ficha": "Young, 19. Could sell ice to a cop off duty. Talks loud, closes fast.",
        "legacy": ["Pilão"],
    },
    "Roxy": {
        "papel": "olheiro",
        "custo": 400,
        "idade": 20,
        "ficha": "Young, 20. Sits by the window and sees the whole street. Nothing hits the block without her knowing.",
        "legacy": ["Vidraceira"],
    },
    "Cass Vane": {
        "papel": "cuidador",
        "custo": 600,
        "idade": 23,
        "ficha": "Young grow hand, 23. Treats every plant by name and talks to the crop.",
        "legacy": ["Seu Dino"],
    },
    "Ivy": {
        "papel": "gerente",
        "custo": 500,
        "idade": 21,
        "ficha": "Young, 21. Runs the money, the profit, and the crew's gun sales.",
        "legacy": ["Sophia"],
    },
    "Mason": {
        "papel": "vendedor",
        "custo": 700,
        "idade": 22,
        "ficha": "Young, 22. Street-smart hustler who can move product before the block even wakes up.",
    },
    "Lena": {
        "papel": "olheiro",
        "custo": 750,
        "idade": 24,
        "ficha": "Young, 24. Quiet eyes on the corner, reads trouble two blocks away.",
    },
    "Jules": {
        "papel": "cuidador",
        "custo": 800,
        "idade": 26,
        "ficha": "Young, 26. Green thumb with a calm hand, keeps the backyard breathing.",
    },
    "Trey": {
        "papel": "vendedor",
        "custo": 850,
        "idade": 20,
        "ficha": "Young, 20. Fast talker with a clean smile, turns foot traffic into cash.",
    },
    "Nia": {
        "papel": "olheiro",
        "custo": 900,
        "idade": 22,
        "ficha": "Young, 22. Counts cop cars by ear and never misses a pattern.",
    },
    "Omar": {
        "papel": "cuidador",
        "custo": 950,
        "idade": 28,
        "ficha": "Young, 28. Patient grower, treats the crop like family business.",
    },
    "Shay": {
        "papel": "vendedor",
        "custo": 1000,
        "idade": 25,
        "ficha": "Young, 25. Smooth closer who knows every regular by name.",
    },
    "Dre": {
        "papel": "vendedor",
        "custo": 1100,
        "idade": 21,
        "ficha": "Young, 21. Runs the handoff game clean and never fumbles a sale.",
    },
    "Keisha": {
        "papel": "olheiro",
        "custo": 1150,
        "idade": 23,
        "ficha": "Young, 23. Watches mirrors, rooftops, and bad vibes before they land.",
    },
    "Rico": {
        "papel": "cuidador",
        "custo": 1200,
        "idade": 27,
        "ficha": "Young, 27. Keeps the plants fed, watered, and out of drama.",
    },
    "Tasha": {
        "papel": "vendedor",
        "custo": 1250,
        "idade": 24,
        "ficha": "Young, 24. Sharp seller with a loyal client list and zero fear.",
    },
    "Milo": {
        "papel": "olheiro",
        "custo": 1300,
        "idade": 21,
        "ficha": "Young, 21. Spots heat early and whistles the crew before it gets close.",
    },
    "Bri": {
        "papel": "cuidador",
        "custo": 1350,
        "idade": 25,
        "ficha": "Young, 25. Gentle hands, steady harvests, never wastes a leaf.",
    },
    "Jax": {
        "papel": "vendedor",
        "custo": 1400,
        "idade": 23,
        "ficha": "Young, 23. Loud energy, quick deals, always chasing the next flip.",
    },
    "Sienna": {
        "papel": "olheiro",
        "custo": 1450,
        "idade": 26,
        "ficha": "Young, 26. Calm lookout who maps every exit on the block.",
    },
    "Cruz": {
        "papel": "cuidador",
        "custo": 1500,
        "idade": 29,
        "ficha": "Young, 29. Old-school grower who keeps the backyard on schedule.",
    },
    "Nova": {
        "papel": "vendedor",
        "custo": 1600,
        "idade": 22,
        "ficha": "Young, 22. New blood with hustle, charm, and a phone full of buyers.",
    },
}
const ORDEM := ["Big Tony", "Roxy", "Cass Vane", "Ivy", "Mason", "Lena", "Jules", "Trey", "Nia", "Omar", "Shay", "Dre", "Keisha", "Rico", "Tasha", "Milo", "Bri", "Jax", "Sienna", "Cruz", "Nova"]
const LEGACY_NOMES := {
    "Pilão": "Big Tony",
    "Vidraceira": "Roxy",
    "Seu Dino": "Cass Vane",
    "Sophia": "Ivy",
}
const MAX_OLHEIROS := 2
const REDUCAO_CALOR_POR_OLHEIRO := 0.25
const CICLO_CUIDADOR := 45.0

static var contratados := {}

var _t_cuidado := 0.0

static func nome_canonico(nome: String) -> String:
    return str(LEGACY_NOMES.get(nome, nome))

static func proxima_ficha() -> String:
    for nome in ORDEM:
        if not contratados.has(nome):
            return nome
    return ""

static func contratar(nome: String) -> bool:
    var nome_real := nome_canonico(nome)
    if not FICHAS.has(nome_real) or contratados.has(nome_real):
        return false
    var ficha: Dictionary = FICHAS[nome_real]
    if not Grana.gastar(int(ficha["custo"])):
        return false
    contratados[nome_real] = ficha["papel"]
    if ficha["papel"] == "gerente":
        GerenteDaFaccao.ativar()
    return true

static func quantidade_papel(papel: String) -> int:
    var total := 0
    for papel_contratado in contratados.values():
        if papel_contratado == papel:
            total += 1
    return total

static func intervalo_venda_ponto(base: float) -> float:
    var dividido := base / (1.0 + quantidade_papel("vendedor"))
    return FitaDePiso.fator_fila() * dividido * Vinculos.fator_vendedor()

static func fator_calor() -> float:
    return 1.0 - REDUCAO_CALOR_POR_OLHEIRO * minf(float(quantidade_papel("olheiro")), float(MAX_OLHEIROS))

static func equipe_texto() -> String:
    if contratados.is_empty():
        return "ninguém ainda"
    var nomes: Array[String] = []
    for nome in ORDEM:
        if contratados.has(nome):
            var ficha: Dictionary = FICHAS[nome]
            nomes.append("%s (%s, %d anos)" % [nome, contratados[nome], int(ficha["idade"])])
    return ", ".join(nomes)

func _process(delta: float) -> void:
    if quantidade_papel("cuidador") <= 0:
        return
    _t_cuidado += delta
    if _t_cuidado < CICLO_CUIDADOR:
        return
    _t_cuidado = 0.0
    Grana.brisa += quantidade_papel("cuidador") * LuvaDeJardinagem.brisa_por_ciclo()
    # Fatia 176 (Regador de Latinha): com o regador, o roçado rende mais um pouquinho.
    Grana.brisa += quantidade_papel("cuidador") * RegadorDeLatinha.brisa_extra()
    # Fatia 406 (Gorro do Cuidador): com o gorro de palha, o cuidador rende brisa extra.
    Grana.brisa += quantidade_papel("cuidador") * GorroDoCuidador.brisa_cuidador()
    # Fatia 432 (Cantil do Roçado): com o cantil na cerca, o cuidador rende mais brisa.
    Grana.brisa += quantidade_papel("cuidador") * CantilDoRoçado.brisa_cantil()
    # Fatia 452 (Espantalho do Roçado): com o espantalho na camisa xadrez, o roçado rende mais brisa.
    Grana.brisa += quantidade_papel("cuidador") * EspantalhoDoRoçado.brisa_espantalho()
    # Fatia 478 (Cesta do Cuidador): com a cesta de vime, o roçado colhe brisa sem derrubar nada.
    Grana.brisa += quantidade_papel("cuidador") * CestaDoCuidador.brisa_cesta()
