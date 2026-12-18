class_name FogaoDoBar
extends RefCounted

## Fatia 1893: o fogão do bar assobiava na boca do fundo da cozinha antes do almoço e o fregues que ouvia o fogão do bar acender já pedia a reserva da mesa da janela e cada visita rendia prata

const PRECO_fogao := 4528
const GORJETA_fogao := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_fogao)
	comprada = true

static func gorjeta_fogao() -> int:
	return GORJETA_fogao if comprada else 0
