class_name FaixaDeNoticiasDaEsquinaLote4135
extends RefCounted

## Fatia 4135: Faixa de Noticias da Esquina, O faixa de noticias da esquina foi adicionado ao jogo..

const PRECO_FAIXA_DE_NOTICIAS_DA_ESQUINA_4135 := 9798
const GORJETA_FAIXA_DE_NOTICIAS_DA_ESQUINA_4135 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FAIXA_DE_NOTICIAS_DA_ESQUINA_4135)
	comprada = true

static func gorjeta_faixa_de_noticias_da_esquina_4135() -> int:
	return GORJETA_FAIXA_DE_NOTICIAS_DA_ESQUINA_4135 if comprada else 0
