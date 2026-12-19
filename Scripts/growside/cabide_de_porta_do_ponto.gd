class_name CabideDePortaDoPonto
extends RefCounted

## Fatia 2552: O cabide de porta do ponto, que segura guarda-chuva, bone e sacola de feira tudo pendurado no mesmo gancho.

const PRECO_cabporta := 6505
const GORJETA_cabporta := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cabporta)
	comprada = true

static func gorjeta_cabporta() -> int:
	return GORJETA_cabporta if comprada else 0
