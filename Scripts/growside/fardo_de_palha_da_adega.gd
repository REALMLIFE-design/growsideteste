class_name FardoDePalhaDaAdega
extends RefCounted

## Fatia 1995: o fardo de palha da adega embrulhava a vidraria da entrega com o fio de estopa e o fregues que recebeu o fardo de palha da adega abriu o pacote sem um estalo e cada visita rendia prata

const PRECO_FARDOPALHA := 4834
const GORJETA_FARDOPALHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FARDOPALHA)
	comprada = true

static func gorjeta_fardopalha() -> int:
	return GORJETA_FARDOPALHA if comprada else 0
