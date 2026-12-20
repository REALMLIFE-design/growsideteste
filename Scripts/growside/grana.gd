extends RefCounted
class_name Grana

## Carteira e inventario do Levi D Scott. Estatico: acessivel de qualquer
## lugar do jogo via Grana.adicionar(50), Grana.gastar(10), Grana.brisa, etc.

static var grana := 0
static var grana_suja := 0
static var brisa := 0
static var diamantes := 0
static var sementes := 0

static func adicionar(valor: int) -> void:
    grana += valor
    GerenteDaFaccao.registrar_lucro(valor)

static func gastar(valor: int) -> bool:
    if grana >= valor:
        grana -= valor
        return true
    return false

static func formatar() -> String:
    return "R$ %d" % grana

static func formatar_suja() -> String:
    return "R$ %d sujo" % grana_suja

static func adicionar_diamantes(valor: int) -> void:
    diamantes = maxi(0, diamantes + valor)

static func gastar_diamantes(valor: int) -> bool:
    if diamantes >= valor:
        diamantes -= valor
        return true
    return false

static func formatar_diamantes() -> String:
    return "D$ %d" % diamantes
