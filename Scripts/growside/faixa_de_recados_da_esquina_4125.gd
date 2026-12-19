class_name FaixaDeRecadosDaEsquinaLote4125
extends RefCounted

## Fatia 4125: Faixa de Recados da Esquina, O faixa de recados da esquina foi adicionado ao jogo..

const PRECO_FAIXA_DE_RECADOS_DA_ESQUINA := 9788
const GORJETA_FAIXA_DE_RECADOS_DA_ESQUINA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FAIXA_DE_RECADOS_DA_ESQUINA)
	comprada = true

static func gorjeta_faixa_de_recados_da_esquina() -> int:
	return GORJETA_FAIXA_DE_RECADOS_DA_ESQUINA if comprada else 0
