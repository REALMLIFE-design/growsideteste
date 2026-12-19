class_name MuralDeInformacoesDaEsquina
extends RefCounted

## Fatia 3990: Mural de Informacoes da Esquina, O mural de informacoes da esquina exibia os recados da banca..

const PRECO_MURAL_INFORMACOES := 9653
const GORJETA_MURAL_INFORMACOES := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MURAL_INFORMACOES)
	comprada = true

static func gorjeta_mural_informacoes() -> int:
	return GORJETA_MURAL_INFORMACOES if comprada else 0
