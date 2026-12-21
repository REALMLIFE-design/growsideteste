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
	return PackedVector3Array([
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

static func _malha_fechada(aneis: Array, material: Material) -> ArrayMesh:
	var surface := SurfaceTool.new()
	surface.begin(Mesh.PRIMITIVE_TRIANGLES)
	surface.set_material(material)
	for i in range(aneis.size() - 1):
		var atual: PackedVector3Array = aneis[i]
		var proximo: PackedVector3Array = aneis[i + 1]
		for j in range(atual.size()):
			var k := (j + 1) % atual.size()
			_triangulo(surface, atual[j], proximo[j], proximo[k])
			_triangulo(surface, atual[j], proximo[k], atual[k])
	_tampa(surface, aneis[0], true)
	_tampa(surface, aneis[aneis.size() - 1], false)
	surface.generate_normals()
	return surface.commit()

static func _tampa(surface: SurfaceTool, anel: PackedVector3Array, inverter: bool) -> void:
	var centro := Vector3.ZERO
	for vertice in anel:
		centro += vertice
	centro /= anel.size()
	for j in range(anel.size()):
		var k := (j + 1) % anel.size()
		if inverter:
			_triangulo(surface, centro, anel[k], anel[j])
		else:
			_triangulo(surface, centro, anel[j], anel[k])

static func _triangulo(surface: SurfaceTool, a: Vector3, b: Vector3, c: Vector3) -> void:
	surface.add_vertex(a)
	surface.add_vertex(b)
	surface.add_vertex(c)
