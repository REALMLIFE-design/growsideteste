class_name FaixaDeInformacoesDaEsquina
extends RefCounted

## Fatia 3970: Faixa de Informacoes da Esquina, A faixa de informacoes da esquina exibia os recados da banca..

const PRECO_FAIXA_INFORMACOES := 9633
const GORJETA_FAIXA_INFORMACOES := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FAIXA_INFORMACOES)
	comprada = true

static func gorjeta_faixa_informacoes() -> int:
	return GORJETA_FAIXA_INFORMACOES if comprada else 0
