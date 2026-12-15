extends RefCounted
class_name CupomDaCorrida

## Fatia 255: o cupom de corrida, comprado na Loja por R$220.
## Papelzinho que o taxista assina a cada carona — fregues
## conhecido no ponto: a cada corrida o taxista devolve +R$5
## de troco fiado.

const PRECO_CUPOM := 220
const TROCO_FIADO := 5

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CUPOM):
		return false
	comprada = true
	return true

static func troco() -> int:
	if comprada:
		return TROCO_FIADO
	return 0
