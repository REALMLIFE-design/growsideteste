extends RefCounted
class_name DoceDaBarraca

## Fatia 399: o docinho de jabuticaba que a senhora da barraca oferece
## de amostra na compra da semente, comprado no celular por R$250:
## amostra da barraca rende a gratidão do doce a cada semente
## comprada no mercado.

const PRECO_DOCE := 250
const GRATIDAO_DOCE := 8

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_DOCE):
		return false
	comprada = true
	return true

static func gratidao_doce() -> int:
	if comprada:
		return GRATIDAO_DOCE
	return 0
