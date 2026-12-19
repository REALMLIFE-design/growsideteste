class_name FaixaDeOfertasDaEsquina
extends RefCounted

## Fatia 3900: Faixa de Ofertas da Esquina, A faixa de ofertas da esquina divulgava os precos da banca..

const PRECO_OFERTAS := 9563
const GORJETA_OFERTAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_OFERTAS)
	comprada = true

static func gorjeta_ofertas() -> int:
	return GORJETA_OFERTAS if comprada else 0
