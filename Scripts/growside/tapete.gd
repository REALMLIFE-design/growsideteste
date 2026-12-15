extends RefCounted
class_name TapeteDaPorta

## Fatia 129: o tapete da porta comprado na Loja por R$240 deixa a porta
## do trailer mais respeitada: quando a cobrança do fiado vem, leva 30%
## da brisa do bolso em vez de metade.

const PRECO_TAPETE := 240
const COBRANCA_COM_TAPETE := 0.3
const COBRANCA_PADRAO := 0.5

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_TAPETE):
		return false
	comprado = true
	return true

static func fracao_cobranca() -> float:
	if comprado:
		# Fatia 166 (Vaso de Samambaia): porta enfeitada respeita mais ainda.
		return COBRANCA_COM_TAPETE - VasoDaPorta.reducao_extra()
	return COBRANCA_PADRAO
