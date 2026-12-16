extends RefCounted
class_name GuardaChuvaDoSeguro

## Fatia 573: o guarda-chuva preto reforçado que
## o vendedor segura na hora da chuva, comprado
## por R$577: cada apólice rende +R$11 da gorjeta
## do cliente socorrido que ficou sequinho
## debaixo dele.

const PRECO_GUARDA_CHUVA := 577
const GORJETA_GUARDA_CHUVA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GUARDA_CHUVA):
		return false
	comprada = true
	return true

static func gorjeta_guarda_chuva() -> int:
	if comprada:
		return GORJETA_GUARDA_CHUVA
	return 0
