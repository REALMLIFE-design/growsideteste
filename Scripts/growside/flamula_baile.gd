extends RefCounted
class_name FlamulaDoBaile

## Fatia 344: a flâmula de tecido que o Levi pendurou no alto-falante
## do set, comprada no celular por R$250: o pessoal tira foto no fim
## do baile e a flâmula da foto rende o troco do dia seguinte em
## cada encerramento de evento.

const PRECO_FLAMULA := 250
const TROCO_POR_EVENTO := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FLAMULA):
		return false
	comprada = true
	return true

static func troco_foto() -> int:
	if comprada:
		return TROCO_POR_EVENTO
	return 0
