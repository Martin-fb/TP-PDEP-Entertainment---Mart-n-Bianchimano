class Banda{
    var property nombre 
    var property canon = 1000000

    method popularidad()
    method gastoExtra() = 0
    method presupuesto() = canon + self.gastoExtra()
}

class Rockera inherits Banda{
    var property solosDeGuitarra
    override method popularidad() = solosDeGuitarra * 100
    override method gastoExtra() = 10000
}

class Trapera inherits Banda{
    var property hielo
    override method popularidad() = if (hielo) 1000 else 0
    override method canon() = self.popularidad() * self.popularidad()       
}

class Indie inherits Banda{
    var property cantidadDeInstrumentos
    override method gastoExtra() = 500 * cantidadDeInstrumentos
    override method popularidad() = 3.14 * nombre.lenght()
}
