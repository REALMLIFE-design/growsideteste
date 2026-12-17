class_name PombaDoChefao
extends RefCounted

const PRECO_POMBA := 2113
const GORJETA_POMBA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_POMBA)
	comprada = true

static func gorjeta_pomba() -> int:
	return GORJETA_POMBA if comprada else 0
