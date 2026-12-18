class_name EscadinhaDoPonto
extends RefCounted

## Fatia 2717: a escadinha de dois degraus no ponto ajudava a alcançar o toldo na hora de fechar e a visita que dava uma mão na dobradiça ficava de papo furado e cada visita rendia prata

const PRECO_ESCADINHA := 7000
const GORJETA_ESCADINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESCADINHA)
	comprada = true

static func gorjeta_escadinha() -> int:
	return GORJETA_ESCADINHA if comprada else 0
