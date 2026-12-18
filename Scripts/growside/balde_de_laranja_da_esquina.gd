class_name BaldeDeLaranjaDaEsquina
extends RefCounted

## Fatia 2749: o balde de laranja da esquina chegava cheio da feira de sabado e a visita que levava a duzia da sorte ganhava a laranja doce do alto e cada visita rendia prata

const PRECO_BALDELARANJA := 7096
const GORJETA_BALDELARANJA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BALDELARANJA)
	comprada = true

static func gorjeta_baldelaranja() -> int:
	return GORJETA_BALDELARANJA if comprada else 0
