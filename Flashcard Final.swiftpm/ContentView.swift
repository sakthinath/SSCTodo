import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel =  FlashcardViewModel()
    
    var body: some View {
        VStack(spacing: 30) {
            // HOUR 1: Basic UI - Title
            Text("Flash Cards")
                .font(.largeTitle)
                .bold()
            
            // HOUR 1 & 3: The card with tap gesture
            VStack {
                ZStack {
                    Text(viewModel.currentCard.question)
                        .opacity(viewModel.isShowingAnswer ? 0 : 1)
                    Text(viewModel.currentCard.answer)
                        .opacity(viewModel.isShowingAnswer ? 1 : 0)
                        .rotation3DEffect(.degrees(180), axis: (x: 0, y: 1, z: 0))
                }
                .font(.title2)
                .multilineTextAlignment(.center)
                .padding(40)
            }
            .frame(width: 300, height: 200)
            .background(viewModel.isShowingAnswer ? Color.green.opacity(0.2) : Color.blue.opacity(0.2))
            .cornerRadius(20)
            // HOUR 4: Animation
            .rotation3DEffect(.degrees(viewModel.isShowingAnswer ? 180 : 0), axis: (x: 0, y: 1, z: 0))
            .animation(.easeInOut(duration: 0.3), value: viewModel.isShowingAnswer)
            // HOUR 3: Tap gesture to flip
            .onTapGesture {
                viewModel.flip()
            }
            
            Text("Tap card to flip")
                .foregroundColor(.gray)
            
            // HOUR 1: Navigation buttons
            HStack(spacing: 40) {
                Button("Previous") {
                    viewModel.previous()
                }
                
                Button("Next") {
                    viewModel.next()
                }
            }
            .buttonStyle(.borderedProminent)
            
            // Progress indicator
            Text("\(viewModel.currentIndex + 1) / \(viewModel.cards.count)")
                .foregroundColor(.secondary)
        }
        .padding()
    }
}
