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
		'stateDivergences',
		'flowDivergences',
		'v1',
		'v2',
		'metadata'
	],
	#category : 'D3-WebAPI-backend-responses',
	#package : 'D3-WebAPI',
	#tag : 'backend-responses'
}

{ #category : 'accessing' }
D3DebugResponse >> flowDivergences [

	^ flowDivergences
]

{ #category : 'accessing' }
D3DebugResponse >> flowDivergences: anObject [

	flowDivergences := anObject
]

{ #category : 'initialization' }
D3DebugResponse >> initialize [ 
	flowDivergences := OrderedCollection new.
	stateDivergences := OrderedCollection new.
	v1 := OrderedCollection new.
	v2 := OrderedCollection new
]

{ #category : 'accessing' }
D3DebugResponse >> metadata [

	^ metadata
]

{ #category : 'accessing' }
D3DebugResponse >> metadata: anObject [

	metadata := anObject
]

{ #category : 'initialization' }
D3DebugResponse >> readFromDictionary: aDictionary [


	self class instVarNames do: [ :ivn |
		self perform: ivn asSymbol asMutator with: (aDictionary at: ivn) ].
	flowDivergences := flowDivergences collect: [ :dic |
		                   D3FlowDivergence new readFromDictionary: dic ].
	stateDivergences := stateDivergences collect: [ :dic |
		                    D3StateDivergence new readFromDictionary: dic ].
	v1 := D3CallStack new readFromDictionary: v1.
	v2 := D3CallStack new readFromDictionary: v2.
	metadata := D3DebugResponseMetaData new readFromDictionary: metadata
]

{ #category : 'accessing' }
D3DebugResponse >> stateDivergences [

	^ stateDivergences
]

{ #category : 'accessing' }
D3DebugResponse >> stateDivergences: anObject [

	stateDivergences := anObject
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
