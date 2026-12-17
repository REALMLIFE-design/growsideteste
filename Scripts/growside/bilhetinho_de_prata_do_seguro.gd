class_name BilhetinhoDePrataDoSeguro
extends RefCounted

const PRECO_BILHETINHO_DE_PRATA := 2275
const GORJETA_BILHETINHO_DE_PRATA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BILHETINHO_DE_PRATA)
	comprada = true

static func gorjeta_bilhetinho_de_prata() -> int:
	return GORJETA_BILHETINHO_DE_PRATA if comprada else 0
