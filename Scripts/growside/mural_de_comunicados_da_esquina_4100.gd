class_name MuralDeComunicadosDaEsquinaLote4100
extends RefCounted

## Fatia 4100: Mural de Comunicados da Esquina, O mural de comunicados da esquina foi adicionado ao jogo..

const PRECO_MURAL_DE_COMUNICADOS_DA_ESQUINA := 9763
const GORJETA_MURAL_DE_COMUNICADOS_DA_ESQUINA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MURAL_DE_COMUNICADOS_DA_ESQUINA)
	comprada = true

static func gorjeta_mural_de_comunicados_da_esquina() -> int:
	return GORJETA_MURAL_DE_COMUNICADOS_DA_ESQUINA if comprada else 0
