class_name PainelDeNoticiasDaEsquina
extends RefCounted

## Fatia 3975: Painel de Noticias da Esquina, O painel de noticias da esquina exibia os recados da banca..

const PRECO_NOTICIAS := 9638
const GORJETA_NOTICIAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_NOTICIAS)
	comprada = true

static func gorjeta_noticias() -> int:
	return GORJETA_NOTICIAS if comprada else 0
