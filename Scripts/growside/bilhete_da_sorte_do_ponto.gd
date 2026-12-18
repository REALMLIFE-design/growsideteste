class_name BilheteDaSorteDoPonto
extends RefCounted

## Fatia 2987: o bilhete da sorte do ponto da rifa da igreja rodava na fila da espera e a visita que comprou o bilhete da sorte dividiu o premio com a fila inteira e cada visita rendia prata

const PRECO_BILHETESORTE := 7810
const GORJETA_BILHETESORTE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BILHETESORTE)
	comprada = true

static func gorjeta_bilhetesorte() -> int:
	return GORJETA_BILHETESORTE if comprada else 0
