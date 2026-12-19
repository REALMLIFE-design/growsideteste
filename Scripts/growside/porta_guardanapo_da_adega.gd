class_name PortaGuardanapoDaAdega
extends RefCounted

## Fatia 1270: o porta-guardanapo de lata na mesa da adega segurava o guardanapo de papel da semana e a visita limpava a boca e pedia mais uma dose e cada visita rendia prata

const PRECO_GUARDANAPO := 2659
const GORJETA_GUARDANAPO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GUARDANAPO)
	comprada = true

static func gorjeta_guardanapo() -> int:
	return GORJETA_GUARDANAPO if comprada else 0
