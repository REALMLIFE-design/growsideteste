class_name FaixaDePromocoesDaEsquina
extends RefCounted

## Fatia 3910: Faixa de Promocoes da Esquina, A faixa de promocoes da esquina divulgava as ofertas da banca..

const PRECO_PROMOCOES := 9573
const GORJETA_PROMOCOES := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PROMOCOES)
	comprada = true

static func gorjeta_promocoes() -> int:
	return GORJETA_PROMOCOES if comprada else 0
