class_name CaixaDeCigarroDaAdega
extends RefCounted

## Fatia 2520: A caixa de cigarro da adega, vazia atras do balcao, que guarda caneta, palito e a lista do mercado do fim de semana.

const PRECO_caixcigar := 6409
const GORJETA_caixcigar := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_caixcigar)
	comprada = true

static func gorjeta_caixcigar() -> int:
	return GORJETA_caixcigar if comprada else 0
