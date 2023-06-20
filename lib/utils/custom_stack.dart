class CustomStack<T> {
  final List<T> _stack = [];

  bool get isEmpty => _stack.isEmpty;

  void push(T value) {
    _stack.add(value);
  }

  T pop() {
    if (_stack.isEmpty) {
      throw Exception('Stack is empty');
    }
    return _stack.removeLast();
  }

  T peek() {
    if (_stack.isEmpty) {
      throw Exception('Stack is empty');
    }
    return _stack.last;
  }

  void clear() {
    _stack.clear();
  }
}
