class_name FaixaDeInformesDaEsquinaLote4155
extends RefCounted

## Fatia 4155: Faixa de Informes da Esquina, O faixa de informes da esquina foi adicionado ao jogo..

const PRECO_FAIXA_DE_INFORMES_DA_ESQUINA := 9818
const GORJETA_FAIXA_DE_INFORMES_DA_ESQUINA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FAIXA_DE_INFORMES_DA_ESQUINA)
	comprada = true

static func gorjeta_faixa_de_informes_da_esquina() -> int:
	return GORJETA_FAIXA_DE_INFORMES_DA_ESQUINA if comprada else 0
