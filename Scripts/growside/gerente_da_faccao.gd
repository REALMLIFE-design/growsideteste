extends RefCounted
class_name GerenteDaFaccao

const NOME := "Dona Vera"
const PRECO := 500
const VALOR_VENDA_ARMA := 50

static var ativo := false
static var lucro_total := 0
static var vendas_arma := 0

static func ativar() -> void:
    ativo = true

static func registrar_lucro(valor: int) -> void:
    if ativo:
        lucro_total += valor

static func vender_arma() -> int:
    if not ativo:
        return 0
    vendas_arma += 1
    Grana.adicionar(VALOR_VENDA_ARMA)
    Calor.adicionar(2.0)
    return VALOR_VENDA_ARMA

static func rotulo() -> String:
    if not ativo:
        return "GERENTE DA FACÇÃO: Dona Vera (R$ 500)"
    return "GERENCIA DE DONA VERA | lucro R$ %d | vendas de arma %d" % [lucro_total, vendas_arma]
