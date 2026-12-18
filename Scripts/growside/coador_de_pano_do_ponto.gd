class_name CoadorDePanoDoPonto
extends RefCounted

## Fatia 1317: o coador de pano pendurado no gancho do ponto coava o café na hora e a visita que tomava o primeiro gole pedia a receita pra fazer em casa e cada visita rendia prata

const PRECO_COADOR := 2800
const GORJETA_COADOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COADOR)
	comprada = true

static func gorjeta_coador() -> int:
	return GORJETA_COADOR if comprada else 0
