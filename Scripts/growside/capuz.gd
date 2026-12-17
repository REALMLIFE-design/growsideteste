extends RefCounted
class_name CapuzDoSilencio

## Capuz do silencio: R$200 na Loja do celular. O moletom preto de
## capuz que todo corredor respeita: abaixou a cabeca, virou mais
## um na calçada — a venda na esquina gera 10% menos Calor.

const PRECO_CAPUZ := 200
const REDUCAO := 0.10

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_CAPUZ):
		return false
	comprado = true
	return true

static func fator_discrecao() -> float:
	if comprado:
		# Fatia 160 (Lenço do Pescoço): com o lenço, a discrição dobra.
		return 1.0 - REDUCAO - LencoDoPescoco.reducao_extra()
	return 1.0
