To get started, we need to define the list of abstractions we wish to implement.
Chapter 2 does start defining some pretty clear abstractions. What about Chapter 1?

Chapter 1 more so starts by giving examples of how distribution emerges/is desirable, then describes how the book will model the algorithms used by processes : components/moules, messages (requests/indications), attributes. Chapter 1 doesn't give us abstractions to implement.
Chapter 2 is where the abstractions start being developped, and where the work for this project begins.

This is an Erlang target project and fundamentally we're re-inventing OTP. It's not unthinkable to implement the existing fundamental abstractions for the Javascript target, although that's not currently within the scope of this project.

This project is not to be used in any production environment. It's merely an opportunity for me to understand distributed system abstractions, design and algorithms. Many abstractions found in *Introduction to Reliable and Secure Distributed Programming* closely but do not directly match those found on the BEAM, and as a result, inefficient additional abstraction layers must be implemented. This is useful to closely follow the contents of the book, but is wasteful to create a BEAM-based distributed system.

# Abstractions

## Chapter 1
### Event
Events are triggers between modules. They "call" code from one module to another, all within a single process. They're intra-process communications.

In our context, that's essentially a simple function call. There's no need to create a new abstraction.

When the book describes a *Request* event, that's a function call from a higher module in the stack to a lower module in the stack. An *Indication* event is the return value from the function call.

From this we already have the following properties:
- **Safety**: A request is "never" created out of thin air. A function is only ever executed after it is called by a module higher up the stack.
- **Liveness**: A request event always eventually yields an indication, even if that indication is ignored or `Nil`.

This does mean however that modules in our automata must be strictly organized as a stack, and that triggers (requests) only happen from top to bottom.

## Chapter 2

### Process
Processes in Erlang are straight forward and only require a simple encapsulation.

Every process knows the identity of every other process.

All processes run the same algorithm.

Processes host a set of software components (modules). Modules send messages to each other.

The set of all processes define a *system*

functions:
- *start_system*: starts a system with *N* processs with a given process function
- *rank*: returns the rank (index) of the calling process, or an error if the calling process is not in the system

### Message

It would be smart to use the BEAM's built-in messages/subject system.

Messages have the following properties:
- there must be an unbounded message buffer for each process and each process must read from the buffer explicitly
- messages happen between **processes** (not to be confused with [**events**](#event), which happen between **modules** within a process)
