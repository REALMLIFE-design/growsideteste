class_name PilhaDeLenhaDaAdega
extends RefCounted

## Fatia 1430: a pilha de lenha encostada na parede da adega alimentava o forno do pão e a visita que sentia o cheiro da fumaça já sabia que tinha bolo quente e cada visita rendia prata

const PRECO_pilhalenha := 3139
const GORJETA_pilhalenha := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_pilhalenha)
	comprada = true

static func gorjeta_pilhalenha() -> int:
	return GORJETA_pilhalenha if comprada else 0
