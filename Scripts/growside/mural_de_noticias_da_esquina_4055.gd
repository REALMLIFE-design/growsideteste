class_name MuralDeNoticiasDaEsquinaLote4055
extends RefCounted

## Fatia 4055: Mural de Noticias da Esquina, O mural de noticias da esquina exibia os recados da banca..

const PRECO_MURAL_NOTICIAS_4055 := 9718
const GORJETA_MURAL_NOTICIAS_4055 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MURAL_NOTICIAS_4055)
	comprada = true

static func gorjeta_mural_noticias_4055() -> int:
	return GORJETA_MURAL_NOTICIAS_4055 if comprada else 0
