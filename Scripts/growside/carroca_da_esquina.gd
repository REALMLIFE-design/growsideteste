class_name CarrocaDaEsquina
extends RefCounted

## Fatia 1844: a carroça da esquina parava na sombra do poste do meio-dia e o padeiro que descia da carroça da esquina entregava o pão na janela e cada visita rendia prata

const PRECO_carroca := 4381
const GORJETA_carroca := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_carroca)
	comprada = true

static func gorjeta_carroca() -> int:
	return GORJETA_carroca if comprada else 0
