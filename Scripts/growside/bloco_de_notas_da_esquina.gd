class_name BlocoDeNotasDaEsquina
extends RefCounted

## Fatia 3714: Bloco de Notas da Esquina, O bloco de notas da esquina anotava os recados da banca e da visita..

const PRECO_NOTAS := 9377
const GORJETA_NOTAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_NOTAS)
	comprada = true

static func gorjeta_notas() -> int:
	return GORJETA_NOTAS if comprada else 0
