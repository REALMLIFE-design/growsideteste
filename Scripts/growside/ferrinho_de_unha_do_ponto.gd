class_name FerrinhoDeUnhaDoPonto
extends RefCounted

## Fatia 1407: o ferrinho de unha na caixinha do balcão do ponto arranjava o dedo do fregues apressado e a visita que saia com a unha arrumada sentia que a casa cuidava dele e cada visita rendia prata

const PRECO_FERRINHO := 3070
const GORJETA_FERRINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FERRINHO)
	comprada = true

static func gorjeta_ferrinho() -> int:
	return GORJETA_FERRINHO if comprada else 0
