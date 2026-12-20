extends RefCounted
class_name Clientela

## Memoria de clientes do Levi D Scott. Estatico: a cidade lembra de quem
## comprou, de quem saiu satisfeito e de quem saiu na dele.
## Humor do cliente muda o preco e se ele volta ou some pra sempre.

enum Humor { NOVO, SATISFEITO, DESCONFIAVEL, SUMIU }

const CLIENTES := {
    "Cabelo Duro": "Fala, cria. Ouvi dizer que o menino do trailer ta produzindo coisa boa.",
    "Dona Cleusa": "Menino, isso aqui e pro minha lombada, ouviu? Nao vem me olhar.",
    "Juninho do Fade": "Silencio, parceiro. Nem a Maquina Combustivel humana pode saber.",
    "Ze Boleiro": "Domingao sem isso nao e domingo, e segunda-feira esticada.",
    "Marcia do Ink": "Tatuo a cidade inteira, mas a brisa boa so do menino do trailer.",
    "Tia Marta": "Eu te dou bolo se tu baixar o preco. Mas compra eu compro.",
    "Vava do Baile": "O set vai ouvir falar do meu nome depois desse aqui, cre.",
}

static var memoria := {}
static var reputacao := 0
static var vendas_na_rua := 0
static var total_vendas := 0
static var _indice := 0

static func proximo_cliente() -> String:
    var nomes := CLIENTES.keys()
    nomes.sort()
    for nome in nomes:
        if not memoria.has(nome) or int(memoria[nome].get("humor", Humor.NOVO)) == Humor.SUMIU:
            memoria[nome] = {"humor": Humor.NOVO, "compras": 0}
        if memoria[nome]["compras"] == 0 and int(memoria[nome]["humor"]) != Humor.SUMIU:
            return nome
    for nome in nomes:
        if int(memoria[nome]["humor"]) == Humor.SATISFEITO:
            return nome
    for nome in nomes:
        if int(memoria[nome]["humor"]) == Humor.DESCONFIAVEL:
            return nome
    return nomes[_indice % nomes.size()]

static func humor_de(nome: String) -> int:
    if memoria.has(nome):
        return int(memoria[nome]["humor"])
    return Humor.NOVO

static func preco_para(nome: String) -> int:
    var preco := 60
    match humor_de(nome):
        Humor.SATISFEITO: preco = 75
        Humor.DESCONFIAVEL: preco = 40
        _: preco = 60
    preco += reputacao * NomeNaRua.bonus_por_ponto()
    preco = int(preco * Temporadas.fator_preco())
    return maxi(preco, 20)

static func registrar(nome: String, satisfeito: bool) -> void:
    if not memoria.has(nome):
        memoria[nome] = {"humor": Humor.NOVO, "compras": 0}
    var m: Dictionary = memoria[nome]
    m["compras"] = int(m["compras"]) + 1
    total_vendas += 1
    vendas_na_rua += 1
    ContratosDoChefao.registrar_progresso("venda", 1)
    if satisfeito:
        m["humor"] = Humor.SATISFEITO
        reputacao = mini(reputacao + 1, 10)
    else:
        m["humor"] = Humor.DESCONFIAVEL
        reputacao = maxi(reputacao - 1, 0)
        if int(m["compras"]) >= 2:
            m["humor"] = Humor.SUMIU

static func fala_de(nome: String) -> String:
    return String(CLIENTES.get(nome, "..."))

static func rotulo(nome: String) -> String:
    match humor_de(nome):
        Humor.SATISFEITO: return "%s (ta na sua mao)" % nome
        Humor.DESCONFIAVEL: return "%s (ta na duvida)" % nome
        _: return nome

static func aviso_de_calor() -> bool:
    return vendas_na_rua > 0 and vendas_na_rua % 3 == 0
