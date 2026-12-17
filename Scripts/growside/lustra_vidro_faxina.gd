extends RefCounted
class_name LustraVidroDaFaxina

## Fatia 374: o lustra-vidro que a vó guarda embaixo da pia,
## comprado no celular por R$240: com ele na faxina, todo vidro
## da casa fica limpo e a gorjeta do vidro brilhante cai na mão.

const PRECO_LUSTRA := 240
const GORJETA_VIDRO := 12

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_LUSTRA):
		return false
	comprada = true
	return true

static func lustra_vidro() -> int:
	if comprada:
		return GORJETA_VIDRO
	return 0
