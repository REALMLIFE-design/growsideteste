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
}
const ORDEM := ["Big Tony", "Roxy", "Cass Vane", "Ivy"]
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
