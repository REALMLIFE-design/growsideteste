class_name FaixaDeAvisosDaEsquinaLote4095
extends RefCounted

## Fatia 4095: Faixa de Avisos da Esquina, O faixa de avisos da esquina foi adicionado ao jogo..

const PRECO_FAIXA_DE_AVISOS_DA_ESQUINA := 9758
const GORJETA_FAIXA_DE_AVISOS_DA_ESQUINA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FAIXA_DE_AVISOS_DA_ESQUINA)
	comprada = true

static func gorjeta_faixa_de_avisos_da_esquina() -> int:
	return GORJETA_FAIXA_DE_AVISOS_DA_ESQUINA if comprada else 0
