class_name TorneiraDoGarrafaoDoAdego
extends RefCounted

## Fatia 3300: A torneira de baquelite do garrafa-o do adego, giratoria, que nunca deixa vazar uma gota no balcao.

const PRECO_TORNEIRAGARRAFAO := 8749
const GORJETA_TORNEIRAGARRAFAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TORNEIRAGARRAFAO)
	comprada = true

static func gorjeta_torneiragarrafao() -> int:
	return GORJETA_TORNEIRAGARRAFAO if comprada else 0
