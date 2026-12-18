class_name DoseiraDeCafeDaAdega
extends RefCounted

## Fatia 2490: A doseira de cafe da adega, que media dose de remedio e hoje serve cafe coado pra quem espera a vez no balcao.

const PRECO_dosecafe := 6319
const GORJETA_dosecafe := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_dosecafe)
	comprada = true

static func gorjeta_dosecafe() -> int:
	return GORJETA_dosecafe if comprada else 0
