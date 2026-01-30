import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel: TodoViewModel
    
    init() {
       
        let repository = LocalTodoRepository()
        _viewModel = StateObject(wrappedValue: TodoViewModel(
            todoRepository: repository
        ))
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemGroupedBackground)
                    .ignoresSafeArea()
                
                if viewModel.isLoading {
                    ProgressView("Loading...")
                } else if viewModel.todos.isEmpty {
                    emptyStateView
                } else {
                    todoListView
                }
            }
            .navigationTitle("Session Tasks")
            .navigationViewStyle(.stack)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                HStack(spacing: 15) {
                    // Weather button with live temperature
                    Button(action: {
                        viewModel.showWeather = true
                    }) {
                        HStack(spacing: 4) {
                            Image(systemName: viewModel.weatherIcon)
                                .symbolRenderingMode(.multicolor)
                            
                            if let temp = viewModel.currentTemperature {
                                Text(temp)
                                    .font(.caption)
                                    .fontWeight(.medium)
                            }
                        }
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.blue.opacity(0.1))
                        .cornerRadius(8)
                    }
                    
                    // Menu
                    Menu {
                        Button(action: { viewModel.showAddTodo = true }) {
                            Label("Add Task", systemImage: "plus")
                        }
                        Button(action: {
                            Task { await viewModel.requestNotificationPermission() }
                        }) {
                            Label("Notifications", 
                                  systemImage: viewModel.notificationPermissionGranted ? "bell.fill" : "bell")
                        }
                    } label: {
                        Image(systemName: "ellipsis.circle")
                    }
                }
            }
            }
            .sheet(isPresented: $viewModel.showAddTodo) {
                AddTodoForm(isPresented: $viewModel.showAddTodo) { todo in
                    Task {
                        await viewModel.addTodo(todo)
                    }
                }
            }
            .sheet(isPresented: $viewModel.showWeather) {
                WeatherView() 
            }
            .alert("Error", isPresented: .constant(viewModel.errorMessage != nil)) {
                Button("OK") {
                    viewModel.errorMessage = nil
                }
            } message: {
                Text(viewModel.errorMessage ?? "")
            }
        }
    }
    
    private var emptyStateView: some View {
        VStack(spacing: 20) {
            Image(systemName: "checklist")
                .font(.system(size: 60))
                .foregroundColor(.gray)
            Text("No tasks yet")
                .font(.title2)
                .foregroundColor(.secondary)
            Text("Tap the + button to add your first task")
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
        }
    }
    
    private var todoListView: some View {
        VStack(spacing: 0) {
            // Statistics
            statsView
            
            // Category Filter
            CategoryFilterView(
                categories: viewModel.categories,
                selectedCategory: $viewModel.selectedCategory
            )
            .padding(.vertical, 8)
            .background(Color(.systemBackground))
            
            // Todo List
            ScrollView {
                LazyVStack(spacing: 12) {
                    ForEach(viewModel.filteredTodos) { todo in
                        TodoCardView(
                            todo: todo,
                            onToggle: {
                                Task {
                                    await viewModel.toggleCompletion(todo)
                                }
                            },
                            onDelete: {
                                Task {
                                    await viewModel.deleteTodo(todo)
                                }
                            }
                        )
                        .padding(.horizontal)
                    }
                }
                .padding(.vertical)
            }
        }
    }
    
    private var statsView: some View {
        HStack {
            StatCard(title: "Total", value: "\(viewModel.todos.count)", color: .blue)
            StatCard(title: "Completed", value: "\(viewModel.completedCount)", color: .green)
            StatCard(title: "Pending", value: "\(viewModel.pendingCount)", color: .orange)
            StatCard(title: "High Priority", value: "\(viewModel.highPriorityCount)", color: .red)
        }
        .padding()
        .background(Color(.systemBackground))
    }
}

struct StatCard: View {
    let title: String
    let value: String
    let color: Color
    
    var body: some View {
        VStack {
            Text(value)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(color)
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
    }
}


#Preview {
    ContentView()
}
