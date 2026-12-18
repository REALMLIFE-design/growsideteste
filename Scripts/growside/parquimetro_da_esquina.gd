class_name ParquimetroDaEsquina
extends RefCounted

## Fatia 2629: o parquimetro velho da esquina que ninguem mais poe moeda mas continua de pe, virou ponto de encontro

const PRECO_PARQUIMETRO := 6736
const GORJETA_PARQUIMETRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PARQUIMETRO)
	comprada = true

static func gorjeta_parquimetro() -> int:
	return GORJETA_PARQUIMETRO if comprada else 0
