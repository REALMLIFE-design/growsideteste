class_name BicicletaDaEsquina
extends RefCounted

## Fatia 1259: a bicicleta encostada no poste da esquina com o capacete no guidão virava assunto de quem passava e a visita parava pra elogiar o batch e cada visita rendia prata e cada visita rendia prata

const PRECO_BICI := 2626
const GORJETA_BICI := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BICI)
	comprada = true

static func gorjeta_bici() -> int:
	return GORJETA_BICI if comprada else 0
