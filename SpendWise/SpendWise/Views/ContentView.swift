import SwiftUI

struct ContentView: View {
    @EnvironmentObject var viewModel: ExpenseViewModel
    @State private var showingAddExpense = false
    
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 16) {
                
                // Total Spent Section
                VStack(alignment: .leading, spacing: 4) {
                    Text("Total Spent")
                        .font(.headline)
                        .foregroundColor(.secondary)
                    
                    Text(viewModel.totalSpent,
                         format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                        .font(.largeTitle.bold())
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                
                // Sort Picker
                Picker("Sort by", selection: $viewModel.sortOption) {
                    ForEach(ExpenseViewModel.SortOption.allCases) { option in
                        Text(option.rawValue).tag(option)
                    }
                }
                .pickerStyle(.segmented)
                
                // Expense List / Empty State
                if viewModel.sortedExpenses.isEmpty {
                    VStack(spacing: 12) {
                        Image(systemName: "tray")
                            .font(.system(size: 40))
                            .foregroundColor(.secondary)
                        Text("No expenses yet")
                            .font(.headline)
                        Text("Tap + to add your first expense.")
                            .foregroundColor(.secondary)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    List {
                        ForEach(viewModel.sortedExpenses) { expense in
                            ExpenseRow(expense: expense)
                                .swipeActions {
                                    Button(role: .destructive) {
                                        viewModel.deleteExpense(expense)
                                    } label: {
                                        Label("Delete", systemImage: "trash")
                                    }
                                }
                        }
                        .onDelete(perform: viewModel.deleteExpense)
                    }
                    .listStyle(.plain)
                }
            }
            .padding()
            .navigationTitle("SpendWise")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showingAddExpense = true
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                    }
                }
            }
            .sheet(isPresented: $showingAddExpense) {
                AddExpenseView()
                    .environmentObject(viewModel)
            }
        }
    }
}

// MARK: - Inline ExpenseRow (Fixes “Cannot find ExpenseRow” error)
struct ExpenseRow: View {
    let expense: Expense
    
    var body: some View {
        HStack(spacing: 12) {
            
            Image(systemName: expense.category.iconName)
                .font(.title3)
                .foregroundColor(.blue)
                .frame(width: 32, height: 32)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(expense.title)
                    .font(.headline)
                
                Text(expense.category.rawValue)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            VStack(alignment: .trailing, spacing: 2) {
                Text(expense.amount,
                     format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                    .font(.headline)
                
                Text(expense.date, style: .date)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .padding(.vertical, 6)
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
            .environmentObject(ExpenseViewModel())
    }
}
