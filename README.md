# D3-WebAPI-Implementation

## Installation
### Pharo
Put baseline here.

## API

### API summary

| Resource | POST | GET | PUT | DELETE |
| -------- | ---- | --- | --- | ------ |
|/debug    |Starts a differential debugging session  | Error | Error   |  Error      |
| /traces/{version}/{id} | Error | Retrieve a point in the execution | Error | Error |
| /traces?version=v1 | Error | Retrieve the list of traces | Error | Error |
| /traces/{version}/{id}/state | Error | Retrieve the state at a specific step | Error | Error |
| /divergences | Error | Retrieve the list of divergences | Error | Error |
| /divergences?type=flow | Error | Retrieve divergences filtered by flow type | Error | Error |
| /divergences?type=state | Error | Retrieve divergences filtered by state type | Error | Error |
| /divergences/{id} | Error | Retrieve the details of a divergence | Error | Error |
| /query | Submit a complex query on traces | Error | Error | Error |

### API definition

> **Start a debugging session**
> 
> **HTTP** http:<area>//localhost:port/debug
> 
> **JSON** {"@type":"D3DebugConfiguration", "origin":{git-url}, "modified":{git-url}}

# Supported Query Types

> **What does this test check?**
>
> **HTTP** `POST /query`
>
> **JSON**
> ```json
> {
>   "query": "test.purpose",
>   "executionPointId": "12"
> }
> ```

> **What does this code do?**
>
> **HTTP** `POST /query`
>
> **JSON**
> ```json
> {
>   "query": "code.behavior",
>   "method": "methodX"
> }
> ```
>
> or
>
> ```json
> {
>   "query": "code.behavior",
>   "class": "TestClass"
> }
> ```

> **What is the result of executing this method?**
>
> **HTTP** `POST /query`
>
> **JSON**
> ```json
> {
>   "query": "execution.result",
>   "method": "foo"
> }
> ```

> **Which execution path is being taken?**
>
> **HTTP** `POST /query`
>
> **JSON**
> ```json
> {
>   "query": "execution.path",
>   "executionPointId": "t1"
> }
> ```

> **How does control reach this point?**
>
> **HTTP** `POST /query`
>
> **JSON**
> ```json
> {
>   "query": "control.flow",
>   "executionPointId": "t1"
> }
> ```

> **Is this control flow recursive?**
>
> **HTTP** `POST /query`
>
> **JSON**
> ```json
> {
>   "query": "control.recursive",
>   "method": "foo"
> }
> ```

> **When is this method called?**
>
> **HTTP** `POST /query`
>
> **JSON**
> ```json
> {
>   "query": "execution.time",
>   "method": "foo"
> }
> ```

> **What is the state before the failure?**
>
> **HTTP** `POST /query`
>
> **JSON**
> ```json
> {
>   "query": "state.beforeFailure"
> }
> ```

> **What are the values of the variables?**
>
> **HTTP** `POST /query`
>
> **JSON**
> ```json
> {
>   "query": "state.variables",
>   "executionPointId": "t1"
> }
> ```

> **Is this object null?**
>
> **HTTP** `POST /query`
>
> **JSON**
> ```json
> {
>   "query": "state.isNull",
>   "object": "obj1"
> }
> ```

> **What does this collection contain?**
>
> **HTTP** `POST /query`
>
> **JSON**
> ```json
> {
>   "query": "state.collection.content",
>   "object": "list1"
> }
> ```

> **Where is this method called?**
>
> **HTTP** `POST /query`
>
> **JSON**
> ```json
> {
>   "query": "code.references",
>   "method": "foo"
> }
> ```

> **Where is this class instantiated?**
>
> **HTTP** `POST /query`
>
> **JSON**
> ```json
> {
>   "query": "code.instantiation",
>   "class": "MyClass"
> }
> ```

> **What is the type hierarchy of this class?**
>
> **HTTP** `POST /query`
>
> **JSON**
> ```json
> {
>   "query": "type.hierarchy",
>   "class": "MyClass"
> }
> ```

> **What does the failure look like?**
>
> **HTTP** `POST /query`
>
> **JSON**
> ```json
> {
>   "query": "failure.description"
> }
> ```

> **When does the divergence begin?**
>
> **HTTP** `POST /query`
>
> **JSON**
> ```json
> {
>   "query": "diff.start"
> }
> ```

> **When do the states diverge?**
>
> **HTTP** `POST /query`
>
> **JSON**
> ```json
> {
>   "query": "diff.state"
> }
> ```

> **What are the differences in execution flow?**
>
> **HTTP** `POST /query`
>
> **JSON**
> ```json
> {
>   "query": "diff.flow"
> }
> ```

> **What are the code differences?**
>
> **HTTP** `POST /query`
>
> **JSON**
> ```json
> {
>   "query": "diff.code"
> }
> ```

> **Are the arguments equivalent?**
>
> **HTTP** `POST /query`
>
> **JSON**
> ```json
> {
>   "query": "diff.arguments",
>   "method": "foo",
>   "executionPointId": "12"
> }
> ```
>
> `executionPointId` is optional.
