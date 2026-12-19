class_name ColchaDeRetalhoDoPonto
extends RefCounted

## Fatia 2522: A colcha de retalho do ponto, costurada pela mae do dono, que cobre a caixa da mercearia e esquenta a lembranca dela.

const PRECO_colretalho := 6415
const GORJETA_colretalho := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_colretalho)
	comprada = true

static func gorjeta_colretalho() -> int:
	return GORJETA_colretalho if comprada else 0
