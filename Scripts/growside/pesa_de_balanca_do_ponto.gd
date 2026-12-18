class_name PesaDeBalançaDoPonto
extends RefCounted

## Fatia 1512: o peso de ferro da balança do ponto media a confiança do troco e a visita que via o peso na balança já sabia que o quilo do ponto não enganava ninguém e cada visita rendia prata

const PRECO_pesabalanca := 3385
const GORJETA_pesabalanca := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_pesabalanca)
	comprada = true

static func gorjeta_pesabalanca() -> int:
	return GORJETA_pesabalanca if comprada else 0
