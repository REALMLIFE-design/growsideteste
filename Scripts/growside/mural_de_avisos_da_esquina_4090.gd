class_name MuralDeAvisosDaEsquinaLote4090
extends RefCounted

## Fatia 4090: Mural de Avisos da Esquina, O mural de avisos da esquina foi adicionado ao jogo..

const PRECO_MURAL_DE_AVISOS_DA_ESQUINA := 9753
const GORJETA_MURAL_DE_AVISOS_DA_ESQUINA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MURAL_DE_AVISOS_DA_ESQUINA)
	comprada = true

static func gorjeta_mural_de_avisos_da_esquina() -> int:
	return GORJETA_MURAL_DE_AVISOS_DA_ESQUINA if comprada else 0
