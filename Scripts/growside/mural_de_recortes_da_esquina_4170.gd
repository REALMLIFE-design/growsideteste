class_name MuralDeRecortesDaEsquinaLote4170
extends RefCounted

## Fatia 4170: Mural de Recortes da Esquina, O mural de recortes da esquina foi adicionado ao jogo..

const PRECO_MURAL_DE_RECORTES_DA_ESQUINA := 9833
const GORJETA_MURAL_DE_RECORTES_DA_ESQUINA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MURAL_DE_RECORTES_DA_ESQUINA)
	comprada = true

static func gorjeta_mural_de_recortes_da_esquina() -> int:
	return GORJETA_MURAL_DE_RECORTES_DA_ESQUINA if comprada else 0
