//
//  ContentView.swift
//  Places
//
//  Created by Monserrath Valenzuela on 18/08/25.

/*
 PRINCIPLES SUCCESSFULLY IMPLEMENTED:
 
1. MEANINGFUL NAMES
2. SMALL FUNCTIONS/VIEWS
3. SINGLE RESPONSIBILITY PRINCIPLE
4. SEPARATION OF CONCERNS
5. CONSISTENT FORMATTING
6. APPROPRIATE COMMENTS
 
*/

import SwiftUI

struct ContentView: View {
    @State private var  placeViewModel = PlaceViewModel ()
    
    var body: some View {
        
        NavigationStack {
            VStack(spacing:0) {
                
                HStack{
                    Spacer()// Al ponerlo antes de lo anterior hacemos que lo que este dentro del stack se recorra al lado derecho
                    Image(systemName:"ellipsis.circle.fill")
                        .symbolRenderingMode(.palette)
                        .foregroundStyle(.primary,.secondary.opacity(0.3))
                    //Ponerlo como .primary y .secundary hace que se adapte al modo oscuro, si pusieramos colores fijos estos no se adaptarian.
                }
                .padding(.horizontal)
                
                HStack{
                    Text("Young Adult")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .fontDesign(.serif)
                    Spacer()
                }
                .padding(.horizontal)
                .padding (.bottom, 3.5)
                Divider()
                    .padding(.horizontal)
                    //.padding(.bottom, -3)
                
                
                //}
                List {
                    ForEach(placeViewModel.arrPlaces) { item in
                        NavigationLink {
                            PlaceDetailView(place: item)
                        } label: {
                            PlaceRowView(place:item)
                        }
                    }
                }
                .listStyle(PlainListStyle()) //Elimina el fondo por defecto de List
                
                
            }
        }
        
    }
}

#Preview {
    ContentView()
}
