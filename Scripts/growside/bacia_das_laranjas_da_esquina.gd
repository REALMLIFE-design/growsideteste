class_name BaciaDasLaranjasDaEsquina
extends RefCounted

## Fatia 2769: a bacia das laranjas da esquina empilhava a piramide de laranjas do balcao e a visita que escolhia a laranja do topo levava a casquinha da laranja pra chá e cada visita rendia prata

const PRECO_BACIALARANJA := 7156
const GORJETA_BACIALARANJA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BACIALARANJA)
	comprada = true

static func gorjeta_bacialaranja() -> int:
	return GORJETA_BACIALARANJA if comprada else 0
