extends RefCounted
class_name RadioDoTrailer

## Fatia 230: a rádio do trailer, comprada na Loja por R$240.
## O Nino cola o link da playlist dele (Spotify ou YouTube Music)
## e escuta as próprias músicas no celular do jogo, além das
## estações da Rádio da Brisa, ao vivo e sem direitos autorais.

const PRECO_RADIO := 240

const ESTACOES := {
    "Brisa FM": "https://ice1.somafm.com/groovesalad-128-mp3",
    "Drone da Quadra": "https://ice1.somafm.com/dronezone-128-mp3",
    "Sessao da Meia-Noite": "https://ice1.somafm.com/u80s-128-mp3",
}

static var comprada := false
static var link_spotify := ""
static var link_youtube := ""

static func comprar() -> bool:
    if comprada:
        return false
    if not Grana.gastar(PRECO_RADIO):
        return false
    comprada = true
    return true

static func guardar_spotify(link: String) -> bool:
    if not comprada:
        return false
    if not _link_valido(link, "spotify"):
        return false
    link_spotify = link
    return true

static func guardar_youtube(link: String) -> bool:
    if not comprada:
        return false
    if not _link_valido(link, "youtube") and not _link_valido(link, "youtu.be"):
        return false
    link_youtube = link
    return true

static func _link_valido(link: String, pedaco: String) -> bool:
    return (link.begins_with("https://") or link.begins_with("http://")) and link.contains(pedaco)

static func abrir_spotify() -> bool:
    if comprada and link_spotify != "":
        OS.shell_open(link_spotify)
        return true
    return false

static func abrir_youtube() -> bool:
    if comprada and link_youtube != "":
        OS.shell_open(link_youtube)
        return true
    return false

static func nomes_das_estacoes() -> Array:
    return ESTACOES.keys()

static func abrir_estacao(nome: String) -> bool:
    if comprada and ESTACOES.has(nome):
        OS.shell_open(ESTACOES[nome])
        return true
    return false
