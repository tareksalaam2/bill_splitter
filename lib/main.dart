import 'package:flutter/material.dart';

void main() {
  runApp(const BillSplitterApp());
}

class BillSplitterApp extends StatelessWidget {
  const BillSplitterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bill Splitter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        primaryColor: Colors.tealAccent,
        scaffoldBackgroundColor: const Color(0xFF121212),
        cardColor: const Color(0xFF1E1E1E),
        colorScheme: const ColorScheme.dark(
          primary: Colors.tealAccent,
          secondary: Colors.tealAccent,
          surface: Color(0xFF1E1E1E),
        ),
      ),
      home: const BillSplitterHome(),
    );
  }
}

class BillSplitterHome extends StatefulWidget {
  const BillSplitterHome({super.key});

  @override
  State<BillSplitterHome> createState() => _BillSplitterHomeState();
}

class _BillSplitterHomeState extends State<BillSplitterHome> {
  // Controller to handle the bill input text
  final TextEditingController _billController = TextEditingController();

  int _numberOfPeople = 1;
  double _tipPercentage = 15.0;
  bool _isCustomTip = false;

  // Preset tip percentages
  final List<double> _presets = [0, 10, 15, 20];

  // Helper getters to compute calculated values live
  double get _billAmount {
    return double.tryParse(_billController.text) ?? 0.0;
  }

  double get _tipAmount {
    return _billAmount * (_tipPercentage / 100);
  }

  double get _totalAmount {
    return _billAmount + _tipAmount;
  }

  double get _perPersonShare {
    if (_numberOfPeople <= 0) return 0.0;
    return _totalAmount / _numberOfPeople;
  }

  // Reset all inputs to their default state
  void _resetAll() {
    setState(() {
      _billController.clear();
      _numberOfPeople = 1;
      _tipPercentage = 15.0;
      _isCustomTip = false;
    });
  }

  @override
  void dispose() {
    _billController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Bill Splitter',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          // Clear button in app bar
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.tealAccent),
            tooltip: 'Reset',
            onPressed: _resetAll,
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // --- Result Display Card (Hero Area) ---
              Container(
                padding: const EdgeInsets.all(24.0),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.teal.shade900.withOpacity(0.8),
                      const Color(0xFF1E1E1E),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Colors.tealAccent.withOpacity(0.3),
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.tealAccent.withOpacity(0.05),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    const Text(
                      'Per Person Share',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Large split amount text
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        '${_perPersonShare.toStringAsFixed(2)} EGP',
                        style: const TextStyle(
                          fontSize: 38,
                          fontWeight: FontWeight.w800,
                          color: Colors.tealAccent,
                          letterSpacing: 1.1,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Divider(color: Colors.grey, thickness: 0.5),
                    const SizedBox(height: 10),
                    // Bill detail rows
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total Bill (+ Tip)',
                          style: TextStyle(color: Colors.grey),
                        ),
                        Text(
                          '${_totalAmount.toStringAsFixed(2)} EGP',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Tip Amount',
                          style: TextStyle(color: Colors.grey),
                        ),
                        Text(
                          '${_tipAmount.toStringAsFixed(2)} EGP',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // --- Bill Input Field Card ---
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Bill Amount',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.white70,
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: _billController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.tealAccent,
                        ),
                        // Automatically update state on change for live calculations
                        onChanged: (_) => setState(() {}),
                        decoration: InputDecoration(
                          hintText: '0.00',
                          hintStyle: TextStyle(
                            color: Colors.teal.shade800.withOpacity(0.5),
                          ),
                          prefixText: 'EGP ',
                          prefixStyle: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.tealAccent,
                          ),
                          filled: true,
                          fillColor: const Color(0xFF121212),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color: Colors.tealAccent,
                              width: 1.5,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // --- People Counter Card ---
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Split Between',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.white70,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Number of people',
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          // Decrement button
                          IconButton(
                            onPressed: _numberOfPeople > 1
                                ? () {
                                    setState(() {
                                      _numberOfPeople--;
                                    });
                                  }
                                : null,
                            icon: const Icon(Icons.remove_circle_outline),
                            color: Colors.tealAccent,
                            iconSize: 28,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12.0),
                            child: Text(
                              '$_numberOfPeople',
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          // Increment button (reasonable cap like 100, can edit as needed)
                          IconButton(
                            onPressed: _numberOfPeople < 100
                                ? () {
                                    setState(() {
                                      _numberOfPeople++;
                                    });
                                  }
                                : null,
                            icon: const Icon(Icons.add_circle_outline),
                            color: Colors.tealAccent,
                            iconSize: 28,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // --- Tip Selector Card ---
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Select Tip',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.white70,
                            ),
                          ),
                          Text(
                            '${_tipPercentage.round()}%',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.tealAccent,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      // Preset selection chips
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ..._presets.map((preset) {
                            final isSelected = !_isCustomTip && _tipPercentage == preset;
                            return ChoiceChip(
                              label: Text('${preset.round()}%'),
                              selected: isSelected,
                              selectedColor: Colors.tealAccent.withOpacity(0.2),
                              checkmarkColor: Colors.tealAccent,
                              labelStyle: TextStyle(
                                color: isSelected ? Colors.tealAccent : Colors.white70,
                                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                              ),
                              onSelected: (selected) {
                                if (selected) {
                                  setState(() {
                                    _isCustomTip = false;
                                    _tipPercentage = preset;
                                  });
                                }
                              },
                            );
                          }),
                          // Custom tip selection chip
                          ChoiceChip(
                            label: const Text('Custom'),
                            selected: _isCustomTip,
                            selectedColor: Colors.tealAccent.withOpacity(0.2),
                            checkmarkColor: Colors.tealAccent,
                            labelStyle: TextStyle(
                              color: _isCustomTip ? Colors.tealAccent : Colors.white70,
                              fontWeight: _isCustomTip ? FontWeight.bold : FontWeight.normal,
                            ),
                            onSelected: (selected) {
                              setState(() {
                                _isCustomTip = selected;
                              });
                            },
                          ),
                        ],
                      ),
                      // Animated slider for custom tip percentage
                      if (_isCustomTip) ...[
                        const SizedBox(height: 16),
                        Slider(
                          value: _tipPercentage,
                          min: 0,
                          max: 100,
                          divisions: 100,
                          activeColor: Colors.tealAccent,
                          inactiveColor: Colors.teal.shade900,
                          label: '${_tipPercentage.round()}%',
                          onChanged: (value) {
                            setState(() {
                              _tipPercentage = value;
                            });
                          },
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // --- Reset Button ---
              OutlinedButton.icon(
                onPressed: _resetAll,
                icon: const Icon(Icons.refresh, size: 20),
                label: const Text(
                  'RESET ALL',
                  style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.1),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.redAccent,
                  side: const BorderSide(color: Colors.redAccent, width: 1.2),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
