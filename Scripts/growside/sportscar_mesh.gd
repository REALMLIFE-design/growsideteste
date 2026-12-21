extends RefCounted

static func corpo_solido(material: Material) -> ArrayMesh:
	var aneis: Array = [
		_anel(-2.05, 0.58, 0.28, 0.48),
		_anel(-1.85, 0.82, 0.22, 0.58),
		_anel(-1.45, 0.98, 0.20, 0.68),
		_anel(-0.85, 1.02, 0.20, 0.74),
		_anel(-0.20, 1.02, 0.20, 0.78),
		_anel(0.45, 1.02, 0.20, 0.78),
		_anel(1.10, 0.98, 0.20, 0.72),
		_anel(1.65, 0.90, 0.22, 0.64),
		_anel(1.95, 0.68, 0.28, 0.52),
	]
	return _malha_fechada(aneis, material)

static func cabine_solida(material: Material) -> ArrayMesh:
	var aneis: Array = [
		_anel(-0.75, 0.72, 0.68, 0.72),
		_anel(-0.35, 0.70, 0.68, 1.08),
		_anel(0.35, 0.68, 0.68, 1.16),
		_anel(0.85, 0.72, 0.68, 1.08),
		_anel(1.20, 0.76, 0.68, 0.72),
	]
	return _malha_fechada(aneis, material)

static func _anel(z: float, largura: float, base: float, topo: float) -> PackedVector3Array:
	var pontos := PackedVector3Array([
		Vector3(-largura * 0.72, base, z),
		Vector3(largura * 0.72, base, z),
		Vector3(largura * 0.92, base + 0.04, z),
		Vector3(largura, base + 0.16, z),
		Vector3(largura, topo - 0.12, z),
		Vector3(largura * 0.88, topo - 0.03, z),
		Vector3(largura * 0.62, topo, z),
		Vector3(-largura * 0.62, topo, z),
		Vector3(-largura * 0.88, topo - 0.03, z),
		Vector3(-largura, topo - 0.12, z),
		Vector3(-largura, base + 0.16, z),
		Vector3(-largura * 0.92, base + 0.04, z),
	])
	var detalhado := PackedVector3Array()
	for i in range(pontos.size()):
		var atual := pontos[i]
		var proximo := pontos[(i + 1) % pontos.size()]
		detalhado.append(atual)
		detalhado.append((atual + proximo) * 0.5)
	return detalhado

static func _refinar_aneis(aneis: Array) -> Array:
	var resultado: Array = []
	for i in range(aneis.size() - 1):
		var atual: PackedVector3Array = aneis[i]
		var proximo: PackedVector3Array = aneis[i + 1]
		resultado.append(atual)
		var meio := PackedVector3Array()
		for j in range(atual.size()):
			meio.append((atual[j] + proximo[j]) * 0.5)
		resultado.append(meio)
	resultado.append(aneis[aneis.size() - 1])
	return resultado

static func _malha_fechada(aneis: Array, material: Material) -> ArrayMesh:
	var detalhada: Array = aneis
	for i in range(3):
		detalhada = _refinar_aneis(detalhada)
	var surface := SurfaceTool.new()
	surface.begin(Mesh.PRIMITIVE_TRIANGLES)
	surface.set_material(material)
	var tamanho: int = detalhada[0].size()
	for anel in detalhada:
		for vertice in anel:
			surface.add_vertex(vertice)
	for i in range(detalhada.size() - 1):
		for j in range(tamanho):
			var k := (j + 1) % tamanho
			var a := i * tamanho + j
			var b := i * tamanho + k
			var c := (i + 1) * tamanho + j
			var d := (i + 1) * tamanho + k
			_indice(surface, a, c, d)
			_indice(surface, a, d, b)
	var centro_inicial := detalhada.size() * tamanho
	surface.add_vertex(_centro(detalhada[0]))
	surface.add_vertex(_centro(detalhada[detalhada.size() - 1]))
	_tampa(surface, detalhada[0], 0, centro_inicial, true)
	_tampa(surface, detalhada[detalhada.size() - 1], (detalhada.size() - 1) * tamanho, centro_inicial + 1, false)
	surface.generate_normals()
	return surface.commit()

static func _centro(anel: PackedVector3Array) -> Vector3:
	var centro := Vector3.ZERO
	for vertice in anel:
		centro += vertice
	return centro / anel.size()

static func _tampa(surface: SurfaceTool, anel: PackedVector3Array, offset: int, indice_centro: int, inverter: bool) -> void:
	for j in range(anel.size()):
		var k := (j + 1) % anel.size()
		if inverter:
			_indice(surface, indice_centro, offset + k, offset + j)
		else:
			_indice(surface, indice_centro, offset + j, offset + k)

static func _indice(surface: SurfaceTool, a: int, b: int, c: int) -> void:
	surface.add_index(a)
	surface.add_index(b)
	surface.add_index(c)
