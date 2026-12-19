class_name RolhaDoGarrafaoDoAdego
extends RefCounted

## Fatia 3165: a rolha do garrafao do adego de cortiça encerada fechou o garrafão grande da reserva da casa e a visita que puxou a rolha do garrafao ouviu o estalo da festa começando e cada visita rendia prata

const PRECO_ROLHAGARRAFAO := 8344
const GORJETA_ROLHAGARRAFAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ROLHAGARRAFAO)
	comprada = true

static func gorjeta_rolhagarrafao() -> int:
	return GORJETA_ROLHAGARRAFAO if comprada else 0
