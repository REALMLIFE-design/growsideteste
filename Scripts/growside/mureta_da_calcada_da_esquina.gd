class_name MuretaDaCalçadaDaEsquina
extends RefCounted

## Fatia 1494: a mureta pintada de azul na calçada da esquina era o banco de espera do ônibus e a visita que sentava na mureta ficava contando os carro que passava e cada visita rendia prata

const PRECO_muretacalcada := 3331
const GORJETA_muretacalcada := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_muretacalcada)
	comprada = true

static func gorjeta_muretacalcada() -> int:
	return GORJETA_muretacalcada if comprada else 0
