extends RefCounted
class_name FitaZebrada

## Fatia 352: a fita zebrada de obra que o zelador do prédio
## amarra no braço, comprada no celular por R$260: a ronda fica
## oficial e cada zelada aprovada rende o gorjeta da ronda oficial.

const PRECO_FITA := 260
const GORJETA_POR_RONDA := 12

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FITA):
		return false
	comprada = true
	return true

static func ronda_oficial() -> int:
	if comprada:
		return GORJETA_POR_RONDA
	return 0
