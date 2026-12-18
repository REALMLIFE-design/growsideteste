class_name CaixoteDaJacaDaEsquina
extends RefCounted

## Fatia 3139: o caixote da jaca da esquina empurrou o cheiro forte da fruta pra rua inteira da tarde e a visita que abriu o caixote da jaca partiu o fruto gigante com a vizinhanca e cada visita rendia prata

const PRECO_CAIXOTEJACA := 8266
const GORJETA_CAIXOTEJACA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXOTEJACA)
	comprada = true

static func gorjeta_caixotejaca() -> int:
	return GORJETA_CAIXOTEJACA if comprada else 0
