class_name MuralDeNoticiasDaEsquinaLote4080
extends RefCounted

## Fatia 4080: Mural de Noticias da Esquina, O mural de noticias da esquina foi adicionado ao jogo..

const PRECO_MURAL_DE_NOTICIAS_DA_ESQUINA := 9743
const GORJETA_MURAL_DE_NOTICIAS_DA_ESQUINA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MURAL_DE_NOTICIAS_DA_ESQUINA)
	comprada = true

static func gorjeta_mural_de_noticias_da_esquina() -> int:
	return GORJETA_MURAL_DE_NOTICIAS_DA_ESQUINA if comprada else 0
