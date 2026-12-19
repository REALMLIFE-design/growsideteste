class_name MuralDeNoticiasDaEsquinaLote4130
extends RefCounted

## Fatia 4130: Mural de Noticias da Esquina, O mural de noticias da esquina foi adicionado ao jogo..

const PRECO_MURAL_DE_NOTICIAS_DA_ESQUINA_4130 := 9793
const GORJETA_MURAL_DE_NOTICIAS_DA_ESQUINA_4130 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MURAL_DE_NOTICIAS_DA_ESQUINA_4130)
	comprada = true

static func gorjeta_mural_de_noticias_da_esquina_4130() -> int:
	return GORJETA_MURAL_DE_NOTICIAS_DA_ESQUINA_4130 if comprada else 0
