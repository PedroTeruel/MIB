//
//  GraficoCategorias.swift
//  MIB
//
//  Created by Vitor Silva Souza on 21/12/26.
//

import SwiftUI
import Charts

struct GraficoCategorias: View {
    
    let data: [(label: String, value: Double)]
    
    var innerRadiusRatio: Double = 0.618
    var angularInset: Double = 2.0
    var cornerRadius: Double = 6.0
    var centerIcon: String? = nil
    var centerPercentage: String? = nil
    
    private static let ordemCategorias: [String] = [
        "Alimentação",
        "Compras",
        "Estornos",
        "Lazer",
        "Moradia",
        "Outros",
        "Saúde",
        "Assinaturas",
        "Transporte"
    ]
    
    private var dadosOrdenados: [(label: String, value: Double)] {
        data.sorted { a, b in
            let iA = Self.ordemCategorias.firstIndex(of: a.label) ?? Self.ordemCategorias.count
            
            let iB = Self.ordemCategorias.firstIndex(of: b.label) ?? Self.ordemCategorias.count
            return iA < iB
        }
    }
    
    var body: some View {
        Chart(dadosOrdenados, id: \.label) { item in
            SectorMark(
                angle: .value("Valor", item.value),
                innerRadius: .ratio(innerRadiusRatio),
                angularInset: angularInset
            )
            .cornerRadius(cornerRadius)
            .foregroundStyle(IconeCategoria.cor(para: item.label))
        }
        .chartLegend(.hidden)
        
        //centro do grafico
        .overlay {
            GeometryReader { geo in
                let innerDiameter = min(geo.size.width, geo.size.height) * innerRadiusRatio
                
                VStack(spacing: innerDiameter * 0.04) {
                    if let centerIcon {
                        Image(systemName: centerIcon)
                            .font(.system(size: innerDiameter * 0.30, weight: .semibold))
                    }
                    if let centerPercentage {
                        Text(centerPercentage)
                            .font(.soraMedium(size: innerDiameter * 0.16))
                            .lineLimit(1)
                            .minimumScaleFactor(0.5)
                    }
                }
                .foregroundStyle(.titulosSubTitulos)
                .frame(width: innerDiameter * 0.85, height: innerDiameter * 0.85)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
        //
        
    }
}

#Preview {
    GraficoCategorias(
        data: [
            (label: "Alimentação", value: 450),
            (label: "Transporte", value: 220),
            (label: "Moradia", value: 800),
            (label: "Saúde", value: 180),
            (label: "Lazer", value: 150),
            (label: "Compras", value: 300),
            (label: "Assinaturas", value: 120),
            (label: "Estornos", value: 90),
            (label: "Outros", value: 110)
        ],
        centerIcon: IconeCategoria.nome(para: "Alimentação"),
        centerPercentage: "35%"
    )
    .frame(width: 235, height: 235)
}
