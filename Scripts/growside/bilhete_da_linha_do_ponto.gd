class_name BilheteDaLinhaDoPonto
extends RefCounted

## Fatia 2887: o bilhete da linha do ponto vinha do talao da cobradora com o numero da poltrona e a visita que guardava o bilhete da linha conferia a poltrona da janela e cada visita rendia prata

const PRECO_BILHETELINHA := 7510
const GORJETA_BILHETELINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BILHETELINHA)
	comprada = true

static func gorjeta_bilhetelinha() -> int:
	return GORJETA_BILHETELINHA if comprada else 0
