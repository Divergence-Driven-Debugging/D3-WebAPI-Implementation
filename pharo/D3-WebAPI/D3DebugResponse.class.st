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
	#traits : 'D3TDataObject',
	#classTraits : 'D3TDataObject classTrait',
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

{ #category : 'accessing' }
D3DebugResponse >> divergences [

	^ divergences
]

{ #category : 'accessing' }
D3DebugResponse >> divergences: anObject [

	divergences := anObject
]

{ #category : 'accessing' }
D3DebugResponse >> metadata [

	^ metadata
]

{ #category : 'accessing' }
D3DebugResponse >> metadata: anObject [

	metadata := anObject
]

{ #category : 'accessing' }
D3DebugResponse >> v1 [

	^ v1
]

{ #category : 'accessing' }
D3DebugResponse >> v1: anObject [

	v1 := anObject
]

{ #category : 'accessing' }
D3DebugResponse >> v2 [

	^ v2
]

{ #category : 'accessing' }
D3DebugResponse >> v2: anObject [

	v2 := anObject
]
