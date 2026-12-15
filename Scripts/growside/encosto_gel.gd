extends RefCounted
class_name EncostoDeGel

## Fatia 336: o encosto de gel que o Nino prende no banco do taxi,
## comprado no celular por R$270: o passageiro senta fresquinho, elogia
## o banco e deixa a gorjeta do assento no porta-tudo.

const PRECO_ENCOSTO := 270
const GORJETA_ASSENTO := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ENCOSTO):
		return false
	comprada = true
	return true

static func gorjeta_assento() -> int:
	if comprada:
		return GORJETA_ASSENTO
	return 0
