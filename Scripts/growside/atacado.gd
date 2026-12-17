extends Node
class_name LoteDoAtacado

## Lote do Atacado: quando o estoque aperta, vem um grande cliente que
## leva tudo de uma vez. Vende a R$18 a unidade (menos que na esquina),
## mas nao gasta minigame, nao perde tempo e entra direto na carteira.
## So que negocio grande move a cidade: a pressao da Da Mare sobe e o
## Calor vem junto. Venda de varejo paga mais; atacado paga agora.

const LOTE_MINIMO := 20
const PRECO_POR_UNIDADE := 18
const CALOR_POR_LOTE := 5.0
const PRESSAO_POR_LOTE := 5.0

static var lotes_vendidos := 0

static func preco_do_lote(estoque: int) -> int:
	return maxi(estoque, 0) * FardoDoAtacado.preco_por_unidade() # Fatia 143: o fardo fechado sobe o preço do lote

static func vender(estoque: int) -> int:
	if estoque < LOTE_MINIMO - CarrinhoDoAtacado.lote_minimo_extra(): # Fatia 241: o carrinho leva lote menor
		return -1
	var valor := preco_do_lote(estoque)
	Grana.adicionar(valor)
	Grana.adicionar(PrateleiraDoArmazem.lote_extra())
	Grana.adicionar(FitaDeEmbalagem.gorjeta_fita()) # Fatia 397: a fita de embalagem rende a gorjeta do fardo fechado
	Grana.adicionar(EtiquetaDoArmazem.gorjeta_etiqueta()) # Fatia 430: a etiqueta adesiva rende a gorjeta do lote rotulado
	Grana.adicionar(BarbanteDoFardo.gorjeta_barbante()) # Fatia 449: o barbante de sisal rende a gorjeta do fardo travado
	Grana.adicionar(PaleteDoArmazem.gorjeta_palete()) # Fatia 471: o palete do armazém rende a gorjeta do pé firme
	Grana.adicionar(CordaDoFardo.gorjeta_corda()) # Fatia 497: a corda do fardo rende a gorjeta da carga bem presa
	Grana.adicionar(PapelaoDoLote.gorjeta_papelao()) # Fatia 526: o papelão rende a gorjeta do fundo que não furou
	Grana.adicionar(PaleteDoAtacado.gorjeta_palete()) # Fatia 539: o palete rende a gorjeta da mercadoria seca no palete
	Grana.adicionar(BandejaDeGondolaDoAtacado.gorjeta_bandeja_gondola()) # Fatia 552: a bandeja de gondola rende a gorjeta da gondola sempre cheia
	Grana.brisa = 0
	Calor.adicionar(CALOR_POR_LOTE)
	DaMare.pressao += PRESSAO_POR_LOTE
	lotes_vendidos += 1
	return valor
