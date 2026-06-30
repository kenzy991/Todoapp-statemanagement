// Base class for all Todo states
abstract class Todostate {}

// Initial state when the application starts
class Todointail extends Todostate {}

// State emitted whenever the task list changes
// (add, delete, edit, complete, or clear)
class Todoupdate extends Todostate {}