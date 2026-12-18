class_name PratoDePetiscoDoBar
extends RefCounted

## Fatia 2083: o prato de petisco do bar abriu a conversa da mesa com a borda lascada de sempre e o fregues que beliscou o prato de petisco do bar e cada visita rendia prata

const PRECO_PRATOPETISCO := 5098
const GORJETA_PRATOPETISCO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRATOPETISCO)
	comprada = true

static func gorjeta_pratopetisco() -> int:
	return GORJETA_PRATOPETISCO if comprada else 0
