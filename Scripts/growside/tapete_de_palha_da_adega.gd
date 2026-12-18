class_name TapeteDePalhaDaAdega
extends RefCounted

## Fatia 1420: o tapete de palha na entrada da adega recebia a poeira da rua e a visita que limpava a bota no tapete entrava como quem entra na casa de parente e cada visita rendia prata

const PRECO_TAPETE := 3109
const GORJETA_TAPETE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAPETE)
	comprada = true

static func gorjeta_tapete() -> int:
	return GORJETA_TAPETE if comprada else 0
