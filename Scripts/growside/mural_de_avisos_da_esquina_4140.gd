class_name MuralDeAvisosDaEsquinaLote4140
extends RefCounted

## Fatia 4140: Mural de Avisos da Esquina, O mural de avisos da esquina foi adicionado ao jogo..

const PRECO_MURAL_DE_AVISOS_DA_ESQUINA_4140 := 9803
const GORJETA_MURAL_DE_AVISOS_DA_ESQUINA_4140 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MURAL_DE_AVISOS_DA_ESQUINA_4140)
	comprada = true

static func gorjeta_mural_de_avisos_da_esquina_4140() -> int:
	return GORJETA_MURAL_DE_AVISOS_DA_ESQUINA_4140 if comprada else 0
