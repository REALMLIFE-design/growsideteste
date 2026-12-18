class_name CestaDeFrutaDoPonto
extends RefCounted

## Fatia 2487: A cesta de fruta na porta do ponto, que o dono arruma todo dia de manha e vende metade antes do sol passar da casa dele.

const PRECO_cestfruta := 6310
const GORJETA_cestfruta := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cestfruta)
	comprada = true

static func gorjeta_cestfruta() -> int:
	return GORJETA_cestfruta if comprada else 0
