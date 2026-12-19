class_name MuralDeNoticiasDaEsquinaLote4075
extends RefCounted

## Fatia 4075: Mural de Noticias da Esquina, O mural de noticias da esquina exibia os recados da banca..

const PRECO_MURAL_NOTICIAS_4075 := 9738
const GORJETA_MURAL_NOTICIAS_4075 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MURAL_NOTICIAS_4075)
	comprada = true

static func gorjeta_mural_noticias_4075() -> int:
	return GORJETA_MURAL_NOTICIAS_4075 if comprada else 0
