class_name CaixaDeCigarroDoPonto
extends RefCounted

## Fatia 2437: A caixa de cigarro cravada na parede do ponto, que virou carteirinha da turma: quem prende, anota no bloquinho ao lado.

const PRECO_caixcig := 6160
const GORJETA_caixcig := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_caixcig)
	comprada = true

static func gorjeta_caixcig() -> int:
	return GORJETA_caixcig if comprada else 0
