class_name CaixaDeCorreioDaEsquina
extends RefCounted

## Fatia 1250: a caixa de correio na esquina recebia carta de quem morava longe e a visita que escrevia voltava pra ler a resposta e cada visita rendia prata

const PRECO_CAIXA := 2611
const GORJETA_CAIXA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXA)
	comprada = true

static func gorjeta_caixa() -> int:
	return GORJETA_CAIXA if comprada else 0
