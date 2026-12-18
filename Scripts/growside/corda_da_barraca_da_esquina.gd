class_name CordaDaBarracaDaEsquina
extends RefCounted

## Fatia 3004: a corda da barraca da esquina esticada no gancho da parede segurava a lona na ventania e a visita que segurou a corda da barraca salvou a banca na hora do temporal e cada visita rendia prata

const PRECO_CORDABARRACA := 7861
const GORJETA_CORDABARRACA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CORDABARRACA)
	comprada = true

static func gorjeta_cordabarraca() -> int:
	return GORJETA_CORDABARRACA if comprada else 0
