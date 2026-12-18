class_name DouradoDaVila
extends RefCounted

## Fatia 1231: o por do sol da vila pintava o ceu de dourado e a visita
## que chegava nessa hora ficava mais tempo na esquina e a prata rendia.
## Padrao visual (qualidade maxima): ciclo dia/noite com grading —
## quatro estados congelados (amanhecer rosa, dia claro, dourado, noite).

const PRECO_SOL := 2554
const GORJETA_SOL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SOL)
	comprada = true

static func gorjeta_sol() -> int:
	return GORJETA_SOL if comprada else 0

static func ceu_topo_hora(hora: int) -> Color:
	if not comprada:
		return Color(0.35, 0.52, 0.78)
	if hora <= 6:
		return Color(0.25, 0.38, 0.56)
	if hora <= 12:
		return Color(0.25, 0.47, 0.75)
	if hora <= 18:
		return Color(0.17, 0.29, 0.49)
	return Color(0.06, 0.09, 0.18)

static func ceu_horizonte_hora(hora: int) -> Color:
	if not comprada:
		return Color(0.75, 0.75, 0.75)
	if hora <= 6:
		return Color(0.91, 0.66, 0.49)
	if hora <= 12:
		return Color(0.81, 0.88, 0.92)
	if hora <= 18:
		return Color(0.94, 0.73, 0.41)
	return Color(0.12, 0.16, 0.27)

static func cor_sol_hora(hora: int) -> Color:
	if not comprada:
		return Color(1.0, 0.95, 0.9)
	if hora <= 6:
		return Color(1.0, 0.8, 0.65)
	if hora <= 12:
		return Color(1.0, 0.95, 0.85)
	if hora <= 18:
		return Color(1.0, 0.73, 0.41)
	return Color(0.75, 0.8, 0.9)

static func energia_sol_hora(hora: int) -> float:
	if not comprada:
		return 1.0
	if hora <= 6:
		return 0.9
	if hora <= 12:
		return 1.3
	if hora <= 18:
		return 1.2
	return 0.5

static func aplicar_no_ambiente(env: Environment, sol: DirectionalLight3D, hora: int) -> void:
	var ceu := env.sky.sky_material as ProceduralSkyMaterial
	if ceu != null:
		ceu.sky_top_color = ceu_topo_hora(hora)
		ceu.sky_horizon_color = ceu_horizonte_hora(hora)
	sol.light_color = cor_sol_hora(hora)
	sol.light_energy = energia_sol_hora(hora)
