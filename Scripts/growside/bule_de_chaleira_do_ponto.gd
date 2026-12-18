class_name BuleDeChaleiraDoPonto
extends RefCounted

## Fatia 1352: o bule de chaleira preta no canto do ponto servia o chá de erva doce da tarde e a visita que tomava o chá contava a vida inteira na mesa e cada visita rendia prata

const PRECO_BULE := 2905
const GORJETA_BULE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BULE)
	comprada = true

static func gorjeta_bule() -> int:
	return GORJETA_BULE if comprada else 0
