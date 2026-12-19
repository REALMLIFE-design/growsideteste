class_name RasteloDeCanteiroDoQuintal
extends RefCounted

## Fatia 3752: Rastelo de Canteiro do Quintal, O rastelo de canteiro do quintal nivelava a terra para o novo cultivo..

const PRECO_CANTEIRO := 9415
const GORJETA_CANTEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CANTEIRO)
	comprada = true

static func gorjeta_canteiro() -> int:
	return GORJETA_CANTEIRO if comprada else 0
