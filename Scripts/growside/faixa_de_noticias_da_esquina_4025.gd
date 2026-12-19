class_name FaixaDeNoticiasDaEsquinaLote4025
extends RefCounted

## Fatia 4025: Faixa de Noticias da Esquina, A faixa de noticias da esquina exibia os recados da banca..

const PRECO_FAIXA_NOTICIAS_4025 := 9688
const GORJETA_FAIXA_NOTICIAS_4025 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FAIXA_NOTICIAS_4025)
	comprada = true

static func gorjeta_faixa_noticias_4025() -> int:
	return GORJETA_FAIXA_NOTICIAS_4025 if comprada else 0
