class_name FaixaDeNoticiasDaEsquinaLote4085
extends RefCounted

## Fatia 4085: Faixa de Noticias da Esquina, O faixa de noticias da esquina foi adicionado ao jogo..

const PRECO_FAIXA_DE_NOTICIAS_DA_ESQUINA := 9748
const GORJETA_FAIXA_DE_NOTICIAS_DA_ESQUINA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FAIXA_DE_NOTICIAS_DA_ESQUINA)
	comprada = true

static func gorjeta_faixa_de_noticias_da_esquina() -> int:
	return GORJETA_FAIXA_DE_NOTICIAS_DA_ESQUINA if comprada else 0
