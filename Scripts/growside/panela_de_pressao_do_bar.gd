class_name PanelaDePressaoDoBar
extends RefCounted

## Fatia 3588: Panela de Pressao do Bar, A panela de pressao do bar preparava a feijoada do sabado em minutos..

const PRECO_PANELA := 9251
const GORJETA_PANELA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PANELA)
	comprada = true

static func gorjeta_panela() -> int:
	return GORJETA_PANELA if comprada else 0
