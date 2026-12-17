class_name EmbreagemDoNitro
extends RefCounted

## Embreagem do Nitro: R$260 na Loja do celular. A embreagem de
## cerâmica do mecânico Dedé: quando instala o motor turbo na
## garagem, ele devolve +R$35 de desconto na mão de obra.

const PRECO_EMBREAGEM := 260
const DESCONTO_NO_MOTOR := 35

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_EMBREAGEM):
		return false
	comprada = true
	return true

static func desconto() -> int:
	if comprada:
		return DESCONTO_NO_MOTOR
	return 0
