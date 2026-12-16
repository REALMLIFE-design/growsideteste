extends RefCounted
class_name TacoDaSinuca

## Fatia 378: o taco encerado que o dono do bar pendura na parede
## da sinuca, comprado no celular por R$250: tacada raspada nao
## existe mais e cada venda de oleo rende a gorjeta da mesa limpa.

const PRECO_TACO := 250
const GORJETA_MESA_LIMPA := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TACO):
		return false
	comprada = true
	return true

static func mesa_limpa() -> int:
	if comprada:
		return GORJETA_MESA_LIMPA
	return 0
