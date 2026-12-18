class_name AbajurDeBalcãoDoPonto
extends RefCounted

## Fatia 1537: o abajur de balcão do ponto amarelava a luz da hora do fecho e a visita que fechava a compra no abajur demorava mais na conversa e cada visita rendia prata

const PRECO_abajurbalcao := 3460
const GORJETA_abajurbalcao := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_abajurbalcao)
	comprada = true

static func gorjeta_abajurbalcao() -> int:
	return GORJETA_abajurbalcao if comprada else 0
