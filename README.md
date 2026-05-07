# D3-WebAPI-Implementation

## Installation
### Pharo
Put baseline here.

## API

### API summary

| Resource | POST | GET | PUT | DELETE |
| -------- | ---- | --- | --- | ------ |
|/debug    |Starts a differential debugging session  | Error | Error   |  Error      |
|          |      |     |     |        |
|          |      |     |     |        |

### API definition

> **Start a debugging session**
> 
> **HTTP** http:<area>//localhost:port/debug
> 
> **JSON** {"@type":"D3DebugConfiguration", "origin":"..git url..", "modified":"..git url.."}

