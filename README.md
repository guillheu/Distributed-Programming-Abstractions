To get started, we need to define the list of abstractions we wish to implement.
Chapter 2 does start defining some pretty clear abstractions. What about Chapter 1?

Chapter 1 more so starts by giving examples of how distribution emerges/is desirable, then describes how the book will model the algorithms used by processes : components/moules, messages (requests/indications), attributes. Chapter 1 doesn't give us abstractions to implement.
Chapter 2 is where the abstractions start being developped, and where the work for this project begins.

This is an Erlang target project and fundamentally we're re-inventing OTP. It's not unthinkable to implement the existing fundamental abstractions for the Javascript target, although that's not currently within the scope of this project.

# Abstractions
## Chapter 2
### System
A system is composed of a set of [Processes](#Process). The set is presumed to be static.

functions:
- *start*: takes the number of processes to start and the algorithm to run for the processes. Returns the system structure.
- *get_process*: returns `Ok(Process)` for an existing process index, or `Error(Nil)` for any other index.

### Process
Processes in Erlang are straight forward and only require a simple encapsulation.
Every process knows the identity of every other process.
All processes run the same algorithm.

functions:
- *new*: starts a process with a given index and process function
- *rank*: associates each process with an integer index from 1 to N with N the total amount of processes in the system
- *get*: returns the process for a given index
    -> implemented in the system module

### Message