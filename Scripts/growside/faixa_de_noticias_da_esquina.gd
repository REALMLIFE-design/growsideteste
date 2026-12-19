class_name FaixaDeNoticiasDaEsquina
extends RefCounted

## Fatia 3980: Faixa de Noticias da Esquina, A faixa de noticias da esquina exibia os recados da banca..

const PRECO_FAIXA_NOTICIAS := 9643
const GORJETA_FAIXA_NOTICIAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FAIXA_NOTICIAS)
	comprada = true

static func gorjeta_faixa_noticias() -> int:
	return GORJETA_FAIXA_NOTICIAS if comprada else 0
