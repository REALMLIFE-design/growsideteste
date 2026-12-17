extends RefCounted
class_name VentiladorDaBanca

## Fatia 416: o ventilador pequeno que gira a mãozinha na banca e
## refresca o fregues do ponto, comprado no celular por R$240:
## fregues fresquinho rende a gorjeta do ventinho a cada venda na rua.

const PRECO_VENTILADOR := 240
const GORJETA_VENTINHO := 9

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_VENTILADOR):
		return false
	comprada = true
	return true

static func gorjeta_ventinho() -> int:
	if comprada:
		return GORJETA_VENTINHO
	return 0
