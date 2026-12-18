class_name TigelaDoDiaDoBar
extends RefCounted

## Fatia 3148: a tigela do dia do bar de barro esmaltado anunciava o prato do dia no pino do balcao e a visita que escolheu a tigela do dia comeu o melhor da cozinha sem abrir a lista e cada visita rendia prata

const PRECO_TIGELADIA := 8293
const GORJETA_TIGELADIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TIGELADIA)
	comprada = true

static func gorjeta_tigeladia() -> int:
	return GORJETA_TIGELADIA if comprada else 0
