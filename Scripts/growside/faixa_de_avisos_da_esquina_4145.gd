class_name FaixaDeAvisosDaEsquinaLote4145
extends RefCounted

## Fatia 4145: Faixa de Avisos da Esquina, O faixa de avisos da esquina foi adicionado ao jogo..

const PRECO_FAIXA_DE_AVISOS_DA_ESQUINA_4145 := 9808
const GORJETA_FAIXA_DE_AVISOS_DA_ESQUINA_4145 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FAIXA_DE_AVISOS_DA_ESQUINA_4145)
	comprada = true

static func gorjeta_faixa_de_avisos_da_esquina_4145() -> int:
	return GORJETA_FAIXA_DE_AVISOS_DA_ESQUINA_4145 if comprada else 0
