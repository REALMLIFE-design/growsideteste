class_name GeladeiraDeCervejaDoPonto
extends RefCounted

## Fatia 2222: a geladeira de cerveja do ponto zumbiu fria no fundo da loja e cada visita rendia prata

const PRECO_GELOERVEJA := 5515
const GORJETA_GELOERVEJA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GELOERVEJA)
	comprada = true

static func gorjeta_geloerveja() -> int:
	return GORJETA_GELOERVEJA if comprada else 0
