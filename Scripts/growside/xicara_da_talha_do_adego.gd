class_name XicaraDaTalhaDoAdego
extends RefCounted

## Fatia 3075: a xicara da talha do adego de porcelana rachada provava o vinho da casa sem desperdicio e a visita que encheu a xicara da talha sentiu o ano inteiro da bebida no gole e cada visita rendia prata

const PRECO_XICARATALHA := 8074
const GORJETA_XICARATALHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_XICARATALHA)
	comprada = true

static func gorjeta_xicaratalha() -> int:
	return GORJETA_XICARATALHA if comprada else 0
