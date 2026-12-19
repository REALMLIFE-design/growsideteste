class_name PaninhoDoGarrafaoDoAdego
extends RefCounted

## Fatia 3140: o paninho do garrafao do adego de pano encerado cobriu a boca do garrafão contra a luz da janela e a visita que ajustou o paninho do garrafao manteve a bebida da casa escura e fresca e cada visita rendia prata

const PRECO_PANINHOGARRAFAO := 8269
const GORJETA_PANINHOGARRAFAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PANINHOGARRAFAO)
	comprada = true

static func gorjeta_paninhogarrafao() -> int:
	return GORJETA_PANINHOGARRAFAO if comprada else 0
