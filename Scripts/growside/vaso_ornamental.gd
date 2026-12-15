extends RefCounted
class_name VasoOrnamental

## Fatia 337: o vaso ornamentado que a vó curte na janela do quintal,
## comprado no celular por R$280: colheita vira mesa posta — o vaso
## enfeitado deixa a vizinhança comprando a muda por cima e o troco
## do enfeite entra no bolso.

const PRECO_VASO := 280
const ENFEITE_POR_COLHEITA := 13

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_VASO):
		return false
	comprada = true
	return true

static func enfeite_colheita() -> int:
	if comprada:
		return ENFEITE_POR_COLHEITA
	return 0
