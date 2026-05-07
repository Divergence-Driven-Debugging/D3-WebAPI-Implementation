# D3-WebAPI-Implementation

## Installation
### Pharo
Put baseline here.

## API

### API summary

| Resource | POST | GET | PUT | DELETE |
| -------- | ---- | --- | --- | ------ |
|/debug    |Error | Error | Starts a differential debugging session    |  Error      |
|          |      |     |     |        |
|          |      |     |     |        |

### API definition

> **Start a debugging session**
> 
> **HTTP** http:<area>//localhost:port/debug
> 
> **JSON** {"@type":"D3DebugConfiguration", "origin":"o", "modified":"m"}

