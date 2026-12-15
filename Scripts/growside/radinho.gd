extends RefCounted
class_name RadinhoDaBoca

## Fatia 136: o radinho empilhado na caixa de som, comprado na Loja
## por R$300: com o pagode rodando no respiro da boca, a demanda
## volta 2x mais rapido — 0.04 por respiro em vez de 0.02. A rua
## esquece o precinho alto mais cedo.

const PRECO_RADINHO := 300
const RECUPERO_COM_RADINHO := 0.04
const RECUPERO_PADRAO := 0.02

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_RADINHO):
		return false
	comprado = true
	return true

static func recupero() -> float:
	if comprado:
		# Fatia 168 (Toada do Bloco): com a toada, o pagode pega no coro.
		return RECUPERO_COM_RADINHO + ToadaDoBloco.recupero_extra()
	return RECUPERO_PADRAO
