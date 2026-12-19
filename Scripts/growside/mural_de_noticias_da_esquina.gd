class_name MuralDeNoticiasDaEsquina
extends RefCounted

## Fatia 3995: Mural de Noticias da Esquina, O mural de noticias da esquina exibia os recados da banca..

const PRECO_MURAL_NOTICIAS := 9658
const GORJETA_MURAL_NOTICIAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MURAL_NOTICIAS)
	comprada = true

static func gorjeta_mural_noticias() -> int:
	return GORJETA_MURAL_NOTICIAS if comprada else 0
