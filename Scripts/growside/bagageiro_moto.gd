extends RefCounted
class_name BagageiroDaMoto

## Fatia 444: o bagageiro de ferro na traseira da moto, comprado no
## celular por R$240: encomenda amarrada firme que chega sem tombá-la
## no caminho rende +R$12 sujo da carga inteira.

const PRECO_BAGAGEIRO := 240
const GORJETA_BAGAGEIRO := 12

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BAGAGEIRO):
		return false
	comprada = true
	return true

static func gorjeta_bagageiro() -> int:
	if comprada:
		return GORJETA_BAGAGEIRO
	return 0
