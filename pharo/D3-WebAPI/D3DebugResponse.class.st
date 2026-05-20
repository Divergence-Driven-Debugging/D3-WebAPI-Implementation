"
I am returned as a result of the debugger execution.
I contain :
- a list of D3 **divergences** (see subclasses of D3AbstractDivergence)
- a D3CallStack representing execution traces of a **v1** version of the debugged program
- a D3CallStack representing execution traces of a **v2**
- a `D3DebugResponseMetaData`` object
"
Class {
	#name : 'D3DebugResponse',
	#superclass : 'Object',
	#instVars : [
		'divergences',
		'v1',
		'v2',
		'metadata'
	],
	#category : 'D3-WebAPI-backend-responses',
	#package : 'D3-WebAPI',
	#tag : 'backend-responses'
}
