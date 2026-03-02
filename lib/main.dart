import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // Used for formatting the date
import 'expense.dart';

void main() {
  runApp(const ExpenseTrackerApp());
}

class ExpenseTrackerApp extends StatelessWidget {
  const ExpenseTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // 1. Removed debug banner
      title: 'Expense Tracker',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ExpenseListScreen(),
    );
  }
}

class ExpenseListScreen extends StatefulWidget {
  const ExpenseListScreen({super.key});

  @override
  State<ExpenseListScreen> createState() => _ExpenseListScreenState();
}

class _ExpenseListScreenState extends State<ExpenseListScreen> {
  // -----------------------------------------------------------
  // Part B: List Rendering (Dummy Data)
  // Switch this list to [] to test the Empty State
  // -----------------------------------------------------------
  final List<Expense> _registeredExpenses = [
    Expense(id: 'e1', title: 'Groceries', amount: 500, date: DateTime.now()),
    Expense(id: 'e2', title: 'Internet', amount: 100, date: DateTime.now()),
    Expense(id: 'e3', title: 'Coffee', amount: 80, date: DateTime.now()),
    Expense(id: 'e4', title: 'Movie Ticket', amount: 250, date: DateTime.now()),
    Expense(id: 'e5', title: 'Transportation', amount: 50, date: DateTime.now()),
  ];

  // Method to open the modal bottom sheet to add a new expense
  void _openAddExpenseOverlay() {
    showModalBottomSheet(
      context: context,
      builder: (ctx) {
        return const Center(
          child: Text('Form to add expense will go here'),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Expense Tracker'),
      ),
      body: _registeredExpenses.isEmpty
          ? _buildEmptyState() // Part C: Empty State
          : _buildExpenseList(), // Part B: List Rendering
      
      // --- PART C: Floating Action Button ---
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddExpenseOverlay,
        child: const Icon(Icons.add),
      ),
      // --------------------------------------
    );
  }

  // Part C: Empty State Widget
  Widget _buildEmptyState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.inbox, size: 64, color: Colors.grey),
          SizedBox(height: 16),
          Text(
            "No expenses yet",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey),
          ),
          SizedBox(height: 8),
          Text(
            "Tap + to add one",
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  // Part B: List Rendering using ListView.separated
  Widget _buildExpenseList() {
    return ListView.separated(
      itemCount: _registeredExpenses.length,
      separatorBuilder: (ctx, index) => const Divider(),
      itemBuilder: (ctx, index) {
        return ExpenseItem(expense: _registeredExpenses[index]);
      },
    );
  }
}

// -----------------------------------------------------------
// Part A: Reusable ExpenseItem Widget
// -----------------------------------------------------------
class ExpenseItem extends StatelessWidget {
  final Expense expense;

  const ExpenseItem({super.key, required this.expense});

  @override
  Widget build(BuildContext context) {
    // Formatting the date to "Mar 12"
    final formattedDate = DateFormat('MMM dd').format(expense.date);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: ListTile(
        leading: CircleAvatar(
          radius: 30,
          child: Padding(
            padding: const EdgeInsets.all(6),
            child: FittedBox(
              // 2. Changed $ to ₱
              child: Text('₱${expense.amount.toStringAsFixed(2)}'),
            ),
          ),
        ),
        title: Text(
          expense.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(formattedDate),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}