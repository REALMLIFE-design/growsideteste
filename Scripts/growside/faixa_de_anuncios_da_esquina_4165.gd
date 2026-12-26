class_name FaixaDeAnunciosDaEsquinaLote4165
extends RefCounted

## Fatia 4165: Faixa de Anuncios da Esquina, O faixa de anuncios da esquina foi adicionado ao jogo..

const PRECO_FAIXA_DE_ANUNCIOS_DA_ESQUINA := 9828
const GORJETA_FAIXA_DE_ANUNCIOS_DA_ESQUINA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FAIXA_DE_ANUNCIOS_DA_ESQUINA)
	comprada = true

static func gorjeta_faixa_de_anuncios_da_esquina() -> int:
	return GORJETA_FAIXA_DE_ANUNCIOS_DA_ESQUINA if comprada else 0
