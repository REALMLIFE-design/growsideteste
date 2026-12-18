class_name BancaDePeixeFrescoDaEsquina
extends RefCounted

## Fatia 2734: a banca de peixe fresco da esquina chegava do porto de manha cedo e a visita que levava a postada do almoço ficava com a receita do peixeiro e cada visita rendia prata

const PRECO_BANCAPEIXE := 7051
const GORJETA_BANCAPEIXE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANCAPEIXE)
	comprada = true

static func gorjeta_bancapeixe() -> int:
	return GORJETA_BANCAPEIXE if comprada else 0
