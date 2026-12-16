extends RefCounted
class_name ConfeteDaVirada

## Fatia 469: o pacote de confete picado que a quebrada
## joga na virada de temporada, comprado por R$281: cada
## virada com confete no ar rende +R$12 do papel picado.

const PRECO_CONFETE := 281
const CAIXINHA_CONFETE := 12

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CONFETE):
		return false
	comprada = true
	return true

static func caixinha_confete() -> int:
	if comprada:
		return CAIXINHA_CONFETE
	return 0
