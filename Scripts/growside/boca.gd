extends RefCounted
class_name BocaDoCorredor

## Boca do Corredor: uma conversa franca na esquina, R$150 pra calar
## a boca dos cobrador do agiota. Comprada no Banco do celular: com a
## boca fechada, a divida em atraso para de crescer e a cobranca para
## de levar brisa do bolso — o Calor da cobranca continua, que medo de
## agiota nao se compra, so se administra.

const PRECO_BOCA := 150

static var fechada := false

static func fechar() -> bool:
	if fechada:
		return false
	if not Grana.gastar(PRECO_BOCA):
		return false
	fechada = true
	return true

static func crescimento_atraso() -> float:
	if fechada:
		return 0.0
	return FiadoDoCorredor.CRESCIMENTO_ATRASO_MINUTO
