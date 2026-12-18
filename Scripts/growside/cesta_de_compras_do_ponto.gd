class_name CestaDeComprasDoPonto
extends RefCounted

## Fatia 1592: a cesta de compras do ponto circulava de mão em mão na correria do sábado e a visita que enchia a cesta conferia a lista da dona de casa e cada visita rendia prata

const PRECO_cesta := 3625
const GORJETA_cesta := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cesta)
	comprada = true

static func gorjeta_cesta() -> int:
	return GORJETA_cesta if comprada else 0
