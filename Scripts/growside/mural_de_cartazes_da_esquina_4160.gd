class_name MuralDeCartazesDaEsquinaLote4160
extends RefCounted

## Fatia 4160: Mural de Cartazes da Esquina, O mural de cartazes da esquina foi adicionado ao jogo..

const PRECO_MURAL_DE_CARTAZES_DA_ESQUINA := 9823
const GORJETA_MURAL_DE_CARTAZES_DA_ESQUINA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MURAL_DE_CARTAZES_DA_ESQUINA)
	comprada = true

static func gorjeta_mural_de_cartazes_da_esquina() -> int:
	return GORJETA_MURAL_DE_CARTAZES_DA_ESQUINA if comprada else 0
