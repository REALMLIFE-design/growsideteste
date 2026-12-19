class_name ManteigueiraDoPonto
extends RefCounted

## Fatia 1372: a manteigueira de louça na geladeira do ponto guardava a manteiga da fazenda e a visita que passava na bisnaga do pão quente fechava o café com chave de ouro e cada visita rendia prata

const PRECO_MANTEIGUEIRA := 2965
const GORJETA_MANTEIGUEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MANTEIGUEIRA)
	comprada = true

static func gorjeta_manteigueira() -> int:
	return GORJETA_MANTEIGUEIRA if comprada else 0
