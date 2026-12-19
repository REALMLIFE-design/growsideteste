class_name FaixaDeNoticiasDaEsquinaLote4030
extends RefCounted

## Fatia 4030: Faixa de Noticias da Esquina, A faixa de noticias da esquina exibia os recados da banca..

const PRECO_FAIXA_NOTICIAS_4030 := 9693
const GORJETA_FAIXA_NOTICIAS_4030 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FAIXA_NOTICIAS_4030)
	comprada = true

static func gorjeta_faixa_noticias_4030() -> int:
	return GORJETA_FAIXA_NOTICIAS_4030 if comprada else 0
