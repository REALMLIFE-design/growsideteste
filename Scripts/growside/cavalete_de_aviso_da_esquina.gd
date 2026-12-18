class_name CavaleteDeAvisoDaEsquina
extends RefCounted

## Fatia 2454: O cavalete de aviso da esquina, com letras soltas que a turma reorganiza pra anunciar baile, velorio e churrasco na mesma frase.

const PRECO_cavaviso := 6211
const GORJETA_cavaviso := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cavaviso)
	comprada = true

static func gorjeta_cavaviso() -> int:
	return GORJETA_cavaviso if comprada else 0
