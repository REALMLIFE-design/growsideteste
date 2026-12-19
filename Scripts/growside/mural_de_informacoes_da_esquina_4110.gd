class_name MuralDeInformacoesDaEsquinaLote4110
extends RefCounted

## Fatia 4110: Mural de Informacoes da Esquina, O mural de informacoes da esquina foi adicionado ao jogo..

const PRECO_MURAL_DE_INFORMACOES_DA_ESQUINA := 9773
const GORJETA_MURAL_DE_INFORMACOES_DA_ESQUINA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MURAL_DE_INFORMACOES_DA_ESQUINA)
	comprada = true

static func gorjeta_mural_de_informacoes_da_esquina() -> int:
	return GORJETA_MURAL_DE_INFORMACOES_DA_ESQUINA if comprada else 0
