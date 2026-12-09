import Asistentes.Asistente
import Bandas.Banda

object productora{
    const property asistentes = []
    const property bandas = []

    method agregarAsistentes(unAsistente){
        asistentes.add(unAsistente)
    }
    method agregarBandas(unaBanda){
        bandas.add(unaBanda)
    }
    method todasLasEntradas() = asistentes.flatMap({a => a.historialDeEntradas()})
    method entradasVendidas() = self.todasLasEntradas().size()
    method calcularGananciaTotal(){
        const recaudacion = self.todasLasEntradas().sum({e => e.PrecioFinal(self)})
        const presupuestoTotal = bandas.sum({b => b.presupuesto()})
        return recaudacion - presupuestoTotal
        }

    method entradasDeBanda(banda) = self.todasLasEntradas().count({e => e.banda() == banda})

    method bandaMasPopular() = bandas.max({b => self.entradasDeBanda(b)})
    method bonificarVips() {
        asistentes.forEach({a => a.tipoDeAbono().bonificar()})
    }

}
