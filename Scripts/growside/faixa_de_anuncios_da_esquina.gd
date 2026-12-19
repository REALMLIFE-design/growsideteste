class_name FaixaDeAnunciosDaEsquina
extends RefCounted

## Fatia 3880: Faixa de Anuncios da Esquina, A faixa de anuncios da esquina divulgava as ofertas da banca..

const PRECO_ANUNCIOS := 9543
const GORJETA_ANUNCIOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ANUNCIOS)
	comprada = true

static func gorjeta_anuncios() -> int:
	return GORJETA_ANUNCIOS if comprada else 0
