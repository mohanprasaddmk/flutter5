import 'package:flutter/material.dart';
import 'user_budget_model.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Monthly Expense Manager',
      initialRoute: '/',
      routes: {
        '/': (context) => BudgetInputScreen(),
        '/result': (context) => BudgetResultScreen(),
      },
    );
  }
}

class BudgetInputScreen extends StatefulWidget {
  @override
  _BudgetInputScreenState createState() => _BudgetInputScreenState();
}

class _BudgetInputScreenState extends State<BudgetInputScreen> {
  final _formKey = GlobalKey<FormState>();
  final _incomeController = TextEditingController();
  final _rentController = TextEditingController();
  final _foodController = TextEditingController();
  final _transportController = TextEditingController();
  final _othersController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Budget Calculator')),
      body: Padding(
        padding: EdgeInsets.all(100),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _incomeController,
                decoration: InputDecoration(labelText: 'Monthly Income'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || double.tryParse(value) == null || double.parse(value) <= 0) {
                    return 'Enter a positive number';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _rentController,
                decoration: InputDecoration(labelText: 'Rent/EMI'),
                keyboardType: TextInputType.number,
                validator: (value) => value == null || value.isEmpty ? 'Required' : null,
              ),
              TextFormField(
                controller: _foodController,
                decoration: InputDecoration(labelText: 'Food Expenses'),
                keyboardType: TextInputType.number,
                validator: (value) => value == null || value.isEmpty ? 'Required' : null,
              ),
              TextFormField(
                controller: _transportController,
                decoration: InputDecoration(labelText: 'Transport Expenses'),
                keyboardType: TextInputType.number,
                validator: (value) => value == null || value.isEmpty ? 'Required' : null,
              ),
              TextFormField(
                controller: _othersController,
                decoration: InputDecoration(labelText: 'Other Expenses'),
                keyboardType: TextInputType.number,
                validator: (value) => value == null || value.isEmpty ? 'Required' : null,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                child: Text('Calculate'),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final userBudget = UserBudget(
                      income: double.parse(_incomeController.text),
                      rent: double.parse(_rentController.text),
                      food: double.parse(_foodController.text),
                      transport: double.parse(_transportController.text),
                      others: double.parse(_othersController.text),
                    );
                    Navigator.pushNamed(
                      context,
                      '/result',
                      arguments: userBudget,
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class BudgetResultScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final userBudget = ModalRoute.of(context)!.settings.arguments as UserBudget;
    final totalExpenses = userBudget.rent + userBudget.food + userBudget.transport + userBudget.others;
    final balance = userBudget.income - totalExpenses;
    final balanceColor = balance < 0 ? Colors.red : Colors.green;
    final message = balance < 0 ? 'You are overspending!' : 'Good job managing your budget!';

    return Scaffold(
      appBar: AppBar(title: Text('Budget Result')),
      body: Center(
        child: Card(
          elevation: 8,
          margin: EdgeInsets.all(20),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: Icon(Icons.attach_money),
                  title: Text('Monthly Income: ${userBudget.income.toStringAsFixed(2)}'),
                ),
                ListTile(
                  leading: Icon(Icons.home),
                  title: Text('Rent/EMI: ${userBudget.rent.toStringAsFixed(2)}'),
                ),
                ListTile(
                  leading: Icon(Icons.fastfood),
                  title: Text('Food Expenses: ${userBudget.food.toStringAsFixed(2)}'),
                ),
                ListTile(
                  leading: Icon(Icons.directions_bus),
                  title: Text('Transport Expenses: ${userBudget.transport.toStringAsFixed(2)}'),
                ),
                ListTile(
                  leading: Icon(Icons.miscellaneous_services),
                  title: Text('Other Expenses: ${userBudget.others.toStringAsFixed(2)}'),
                ),
                Divider(),
                ListTile(
                  leading: Icon(Icons.account_balance_wallet),
                  title: Text(
                    'Remaining Balance: ${balance.toStringAsFixed(2)}',
                    style: TextStyle(color: balanceColor, fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    message,
                    style: TextStyle(color: balanceColor),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}