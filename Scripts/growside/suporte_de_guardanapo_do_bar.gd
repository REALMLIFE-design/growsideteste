class_name SuporteDeGuardanapoDoBar
extends RefCounted

## Fatia 1563: o suporte de guardanapo do bar segurava o guardanapo da refeição de pressa e a visita que pegava o guardanapo enrolava o sanduíche da viagem e cada visita rendia prata

const PRECO_guardanapo := 3538
const GORJETA_guardanapo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_guardanapo)
	comprada = true

static func gorjeta_guardanapo() -> int:
	return GORJETA_guardanapo if comprada else 0
