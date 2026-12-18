class_name QuadroDeAniversarioDoPonto
extends RefCounted

## Fatia 2027: o quadro de aniversario do ponto lembrou a data dos fregueses fiéis com as canetinhas de sempre e a visita que se achou no quadro de aniversario do ponto e cada visita rendia prata

const PRECO_QUADROANIVERSARIO := 4930
const GORJETA_QUADROANIVERSARIO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_QUADROANIVERSARIO)
	comprada = true

static func gorjeta_quadroaniversario() -> int:
	return GORJETA_QUADROANIVERSARIO if comprada else 0
