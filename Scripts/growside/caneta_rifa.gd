extends RefCounted
class_name CanetaDaRifa

## Fatia 470: a caneta de tinta azul que assina o canhoto
## da rifa da quadra, comprada por R$286: cada prêmio
## sorteado com a assinatura certinha rende +R$11 de caixinha.

const PRECO_CANETA := 286
const CAIXINHA_CANETA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CANETA):
		return false
	comprada = true
	return true

static func caixinha_caneta() -> int:
	if comprada:
		return CAIXINHA_CANETA
	return 0
