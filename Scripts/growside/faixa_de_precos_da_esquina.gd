class_name FaixaDePrecosDaEsquina
extends RefCounted

## Fatia 3890: Faixa de Precos da Esquina, A faixa de precos da esquina exibia as ofertas da banca..

const PRECO_FAIXA_PRECOS := 9553
const GORJETA_FAIXA_PRECOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FAIXA_PRECOS)
	comprada = true

static func gorjeta_faixa_precos() -> int:
	return GORJETA_FAIXA_PRECOS if comprada else 0
