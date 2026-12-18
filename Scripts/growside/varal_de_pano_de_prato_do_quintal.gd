class_name VaralDePanoDePratoDoQuintal
extends RefCounted

## Fatia 1426: o varal de pano de prato atrás da cozinha do quintal balançava o xadrez vermelho ao vento e a visita que jantava na mesa via o pano secando e se sentia em casa de vó e cada visita rendia prata

const PRECO_VARALPRATO := 3127
const GORJETA_VARALPRATO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VARALPRATO)
	comprada = true

static func gorjeta_varalprato() -> int:
	return GORJETA_VARALPRATO if comprada else 0
