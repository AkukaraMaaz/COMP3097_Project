import Foundation

class ExpenseViewModel: ObservableObject {
    @Published var expenses: [Expense] = [] {
        didSet {
            saveExpenses()
        }
    }
    
    private let storageKey = "saved_expenses_v1"
    
    // MARK: - Sorting
    
    enum SortOption: String, CaseIterable, Identifiable {
        case newest = "Newest"
        case oldest = "Oldest"
        case highest = "Highest Amount"
        case lowest = "Lowest Amount"
        
        var id: String { rawValue }
    }
    
    @Published var sortOption: SortOption = .newest
    
    var sortedExpenses: [Expense] {
        switch sortOption {
        case .newest:
            return expenses.sorted { $0.date > $1.date }
        case .oldest:
            return expenses.sorted { $0.date < $1.date }
        case .highest:
            return expenses.sorted { $0.amount > $1.amount }
        case .lowest:
            return expenses.sorted { $0.amount < $1.amount }
        }
    }
    
    // MARK: - Totals
    
    var totalSpent: Double {
        expenses.reduce(0) { $0 + $1.amount }
    }
    
    // MARK: - Init
    
    init() {
        loadExpenses()
    }
    
    // MARK: - CRUD
    
    func addExpense(title: String, amount: Double, category: ExpenseCategory, date: Date) {
        let newExpense = Expense(title: title, amount: amount, category: category, date: date)
        expenses.append(newExpense)
    }
    
    func deleteExpense(at offsets: IndexSet) {
        expenses.remove(atOffsets: offsets)
    }
    
    func deleteExpense(_ expense: Expense) {
        if let index = expenses.firstIndex(where: { $0.id == expense.id }) {
            expenses.remove(at: index)
        }
    }
    
    // MARK: - Persistence
    
    private func saveExpenses() {
        do {
            let data = try JSONEncoder().encode(expenses)
            UserDefaults.standard.set(data, forKey: storageKey)
        } catch {
            print("Error saving expenses: \(error)")
        }
    }
    
    private func loadExpenses() {
        guard let data = UserDefaults.standard.data(forKey: storageKey) else { return }
        do {
            let decoded = try JSONDecoder().decode([Expense].self, from: data)
            expenses = decoded
        } catch {
            print("Error loading expenses: \(error)")
        }
    }
}
