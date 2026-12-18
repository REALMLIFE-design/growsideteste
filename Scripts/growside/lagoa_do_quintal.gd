class_name LagoaDoQuintal
extends RefCounted

## Fatia 1876: a lagoa do quintal juntava água no fundo da baixada depois da chuva e a molecada que brincava perto da lagoa do quintal voltava com os chinelos enlameados e cada visita rendia prata

const PRECO_lagoa := 4477
const GORJETA_lagoa := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_lagoa)
	comprada = true

static func gorjeta_lagoa() -> int:
	return GORJETA_lagoa if comprada else 0
