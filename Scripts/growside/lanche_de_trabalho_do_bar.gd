class_name LancheDeTrabalhoDoBar
extends RefCounted

## Fatia 2033: o lanche de trabalho do bar sustentou o pessoal da obra com o pão generoso de sempre e o pedreiro que devorou o lanche de trabalho do bar e cada visita rendia prata

const PRECO_LANCHETRABALHO := 4948
const GORJETA_LANCHETRABALHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LANCHETRABALHO)
	comprada = true

static func gorjeta_lanchetrabalho() -> int:
	return GORJETA_LANCHETRABALHO if comprada else 0
