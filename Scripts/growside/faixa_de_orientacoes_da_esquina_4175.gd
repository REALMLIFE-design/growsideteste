class_name FaixaDeOrientacoesDaEsquinaLote4175
extends RefCounted

## Fatia 4175: Faixa de Orientacoes da Esquina, O faixa de orientacoes da esquina foi adicionado ao jogo..

const PRECO_FAIXA_DE_ORIENTACOES_DA_ESQUINA := 9838
const GORJETA_FAIXA_DE_ORIENTACOES_DA_ESQUINA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FAIXA_DE_ORIENTACOES_DA_ESQUINA)
	comprada = true

static func gorjeta_faixa_de_orientacoes_da_esquina() -> int:
	return GORJETA_FAIXA_DE_ORIENTACOES_DA_ESQUINA if comprada else 0
