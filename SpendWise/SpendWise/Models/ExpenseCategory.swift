import Foundation

enum ExpenseCategory: String, CaseIterable, Identifiable, Codable {
    case food = "Food"
    case transport = "Transport"
    case entertainment = "Entertainment"
    case bills = "Bills"
    case shopping = "Shopping"
    case other = "Other"
    
    var id: String { rawValue }
    
    var iconName: String {
        switch self {
        case .food: return "fork.knife"
        case .transport: return "car.fill"
        case .entertainment: return "gamecontroller.fill"
        case .bills: return "doc.text.fill"
        case .shopping: return "bag.fill"
        case .other: return "ellipsis.circle.fill"
        }
 
        
        
        
        
        
        
        
        

