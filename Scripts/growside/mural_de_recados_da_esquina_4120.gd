class_name MuralDeRecadosDaEsquinaLote4120
extends RefCounted

## Fatia 4120: Mural de Recados da Esquina, O mural de recados da esquina foi adicionado ao jogo..

const PRECO_MURAL_DE_RECADOS_DA_ESQUINA := 9783
const GORJETA_MURAL_DE_RECADOS_DA_ESQUINA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MURAL_DE_RECADOS_DA_ESQUINA)
	comprada = true

static func gorjeta_mural_de_recados_da_esquina() -> int:
	return GORJETA_MURAL_DE_RECADOS_DA_ESQUINA if comprada else 0
