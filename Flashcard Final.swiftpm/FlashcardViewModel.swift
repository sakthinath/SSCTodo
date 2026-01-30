import SwiftUI

struct Flashcard {
    let question: String
    let answer: String
}

final class FlashcardViewModel: ObservableObject {
    let cards: [Flashcard] = [
        Flashcard(question: "What is SwiftUI?", answer: "A declarative UI framework by Apple"),
        Flashcard(question: "What does @State do?", answer: "Manages mutable state in a View"),
        Flashcard(question: "What is a VStack?", answer: "Arranges views vertically")
    ]
    
    @Published private(set) var currentIndex = 0
    @Published private(set) var isShowingAnswer = false
    
    var currentCard: Flashcard {
        cards[currentIndex]
    }
    
    func flip() {
        isShowingAnswer.toggle()
    }
    
    func next() {
        isShowingAnswer = false
        currentIndex = (currentIndex + 1) % cards.count
    }
    
    func previous() {
        isShowingAnswer = false
        currentIndex = (currentIndex - 1 + cards.count) % cards.count
    }
}


