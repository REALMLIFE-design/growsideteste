class_name MuralDeNoticiasDaEsquinaLote4050
extends RefCounted

## Fatia 4050: Mural de Noticias da Esquina, O mural de noticias da esquina exibia os recados da banca..

const PRECO_MURAL_NOTICIAS_4050 := 9713
const GORJETA_MURAL_NOTICIAS_4050 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MURAL_NOTICIAS_4050)
	comprada = true

static func gorjeta_mural_noticias_4050() -> int:
	return GORJETA_MURAL_NOTICIAS_4050 if comprada else 0
