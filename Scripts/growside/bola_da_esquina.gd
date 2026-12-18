class_name BolaDaEsquina
extends RefCounted

## Fatia 1774: a bola da esquina rolava na rua até o meio-dia e a molecada que corria atrás da bola da esquina chamava o quarteirão inteiro pro jogo e cada visita rendia prata

const PRECO_bola := 4171
const GORJETA_bola := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bola)
	comprada = true

static func gorjeta_bola() -> int:
	return GORJETA_bola if comprada else 0
