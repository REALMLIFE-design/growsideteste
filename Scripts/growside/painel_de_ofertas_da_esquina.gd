class_name PainelDeOfertasDaEsquina
extends RefCounted

## Fatia 3905: Painel de Ofertas da Esquina, O painel de ofertas da esquina destacava as promocoes da banca..

const PRECO_PAINEL_OFERTAS := 9568
const GORJETA_PAINEL_OFERTAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PAINEL_OFERTAS)
	comprada = true

static func gorjeta_painel_ofertas() -> int:
	return GORJETA_PAINEL_OFERTAS if comprada else 0
