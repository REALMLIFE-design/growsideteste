class_name PainelDePromocoesDaEsquina
extends RefCounted

## Fatia 3915: Painel de Promocoes da Esquina, O painel de promocoes da esquina destacava as ofertas da banca..

const PRECO_PAINEL_PROMOCOES := 9578
const GORJETA_PAINEL_PROMOCOES := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PAINEL_PROMOCOES)
	comprada = true

static func gorjeta_painel_promocoes() -> int:
	return GORJETA_PAINEL_PROMOCOES if comprada else 0
