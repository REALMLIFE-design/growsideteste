extends RefCounted
class_name VassouraDaGalera

## Fatia 175: a vassoura da galera, comprada na Loja por R$150: o
## feijão de vassoura que o zelador do colégio aposenta e doa —
## cada contratado varre um canto com vassoura de verdade: com o
## lanche da galera na mesa, o mutirão lava 53 de Calor em vez de 45.

const PRECO_VASSOURA := 150
const CALOR_EXTRA := 8.0

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_VASSOURA):
		return false
	comprada = true
	return true

static func calor_extra() -> float:
	if comprada:
		return CALOR_EXTRA
	return 0.0
