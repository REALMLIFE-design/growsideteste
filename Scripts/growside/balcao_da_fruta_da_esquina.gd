class_name BalcaoDaFrutaDaEsquina
extends RefCounted

## Fatia 2929: o balcao da fruta da esquina de azulejo gasto enfileirava a laranja da semana e a visita que apoiou o troco no balcao da fruta levou a laranja de brinde e cada visita rendia prata

const PRECO_BALCAOFRUTA := 7636
const GORJETA_BALCAOFRUTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BALCAOFRUTA)
	comprada = true

static func gorjeta_balcaofruta() -> int:
	return GORJETA_BALCAOFRUTA if comprada else 0
