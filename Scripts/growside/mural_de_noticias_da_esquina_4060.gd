class_name MuralDeNoticiasDaEsquinaLote4060
extends RefCounted

## Fatia 4060: Mural de Noticias da Esquina, O mural de noticias da esquina exibia os recados da banca..

const PRECO_MURAL_NOTICIAS_4060 := 9723
const GORJETA_MURAL_NOTICIAS_4060 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MURAL_NOTICIAS_4060)
	comprada = true

static func gorjeta_mural_noticias_4060() -> int:
	return GORJETA_MURAL_NOTICIAS_4060 if comprada else 0
