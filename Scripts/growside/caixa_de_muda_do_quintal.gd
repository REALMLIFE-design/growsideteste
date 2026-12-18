class_name CaixaDeMudaDoQuintal
extends RefCounted

## Fatia 2566: A caixa de muda do quintal, de geladeira velha deitada, que cria tomate, pimenta e vizinha curiosa.

const PRECO_caixmuda := 6547
const GORJETA_caixmuda := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_caixmuda)
	comprada = true

static func gorjeta_caixmuda() -> int:
	return GORJETA_caixmuda if comprada else 0
