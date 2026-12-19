class_name FaixaDeComunicadosDaEsquinaLote4105
extends RefCounted

## Fatia 4105: Faixa de Comunicados da Esquina, O faixa de comunicados da esquina foi adicionado ao jogo..

const PRECO_FAIXA_DE_COMUNICADOS_DA_ESQUINA := 9768
const GORJETA_FAIXA_DE_COMUNICADOS_DA_ESQUINA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FAIXA_DE_COMUNICADOS_DA_ESQUINA)
	comprada = true

static func gorjeta_faixa_de_comunicados_da_esquina() -> int:
	return GORJETA_FAIXA_DE_COMUNICADOS_DA_ESQUINA if comprada else 0
