class_name FaixaDeInformacoesDaEsquinaLote4115
extends RefCounted

## Fatia 4115: Faixa de Informacoes da Esquina, O faixa de informacoes da esquina foi adicionado ao jogo..

const PRECO_FAIXA_DE_INFORMACOES_DA_ESQUINA := 9778
const GORJETA_FAIXA_DE_INFORMACOES_DA_ESQUINA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FAIXA_DE_INFORMACOES_DA_ESQUINA)
	comprada = true

static func gorjeta_faixa_de_informacoes_da_esquina() -> int:
	return GORJETA_FAIXA_DE_INFORMACOES_DA_ESQUINA if comprada else 0
