class_name MuralDeNoticiasDaEsquinaLote4065
extends RefCounted

## Fatia 4065: Mural de Noticias da Esquina, O mural de noticias da esquina exibia os recados da banca..

const PRECO_MURAL_NOTICIAS_4065 := 9728
const GORJETA_MURAL_NOTICIAS_4065 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MURAL_NOTICIAS_4065)
	comprada = true

static func gorjeta_mural_noticias_4065() -> int:
	return GORJETA_MURAL_NOTICIAS_4065 if comprada else 0
