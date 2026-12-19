class_name CaixaDeFricasseDoPonto
extends RefCounted

## Fatia 1927: a caixa de fricasse do ponto viajava do galinheiro pro balcão da marmita da quinta e a visita que comprava da caixa de fricasse do ponto levava o pão pra molhar em casa e cada visita rendia prata

const PRECO_fricasse := 4630
const GORJETA_fricasse := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_fricasse)
	comprada = true

static func gorjeta_fricasse() -> int:
	return GORJETA_fricasse if comprada else 0
