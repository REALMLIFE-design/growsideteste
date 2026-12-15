extends RefCounted
class_name MochilaTermica

## A mochila termica: compra no Mercado da Brisa pelo celular, vem no
## mesmo dia. E uma saco termico forrado que carrega o dobro de brisa
## numa venda so: o cliente leva o pacote e paga o pacote. Quem vende
## de mao cheia nao perde tempo na esquina.

const PRECO_MOCHILA := 500
const FATOR_CARGA := 2.0

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_MOCHILA):
		return false
	comprada = true
	return true

static func fator_carga() -> float:
	if comprada:
		return FATOR_CARGA
	return 1.0

static func unidades_por_venda() -> int:
	return int(fator_carga()) + SacolaDoCorredor.extra() + AlmofadaDoBanco.extra_unidade() + AlcaDaSacola.unidade_extra()
