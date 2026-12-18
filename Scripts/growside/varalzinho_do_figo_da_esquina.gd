class_name VaralzinhoDoFigoDaEsquina
extends RefCounted

## Fatia 3224: varalzinho de corda onde o figo meio verde termina de amadurecer

const PRECO_VARALZINHOFIGO := 8521
const GORJETA_VARALZINHOFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VARALZINHOFIGO)
	comprada = true

static func gorjeta_varalzinhofigo() -> int:
	return GORJETA_VARALZINHOFIGO if comprada else 0
