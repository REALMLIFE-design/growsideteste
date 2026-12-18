class_name PrateleiraDeSafraDaAdega
extends RefCounted

## Fatia 2065: a prateleira de safra da adega organizou as garrafas por ano com as etiquetas amarelando de sempre e o fregues que caçou a safra na prateleira de safra da adega e cada visita rendia prata

const PRECO_PRATELEIRASAFRA := 5044
const GORJETA_PRATELEIRASAFRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRATELEIRASAFRA)
	comprada = true

static func gorjeta_rateleirasafra() -> int:
	return GORJETA_PRATELEIRASAFRA if comprada else 0
