class_name MuralDeNoticiasDaEsquinaLote4070
extends RefCounted

## Fatia 4070: Mural de Noticias da Esquina, O mural de noticias da esquina exibia os recados da banca..

const PRECO_MURAL_NOTICIAS_4070 := 9733
const GORJETA_MURAL_NOTICIAS_4070 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MURAL_NOTICIAS_4070)
	comprada = true

static func gorjeta_mural_noticias_4070() -> int:
	return GORJETA_MURAL_NOTICIAS_4070 if comprada else 0
