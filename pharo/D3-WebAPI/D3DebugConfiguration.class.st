Class {
	#name : 'D3DebugConfiguration',
	#superclass : 'Object',
	#instVars : [
		'origin',
		'modified'
	],
	#category : 'D3-WebAPI',
	#package : 'D3-WebAPI'
}

{ #category : 'accessing' }
D3DebugConfiguration >> modified [

	^ modified
]

{ #category : 'accessing' }
D3DebugConfiguration >> modified: anObject [

	modified := anObject
]

{ #category : 'accessing' }
D3DebugConfiguration >> origin [

	^ origin
]

{ #category : 'accessing' }
D3DebugConfiguration >> origin: anObject [

	origin := anObject
]

{ #category : 'as yet unclassified' }
D3DebugConfiguration >> readFromDictionary: aDictionary [

	self class instVarNames do: [ :ivn |
		self perform: ivn asSymbol asMutator with: (aDictionary at: ivn) ]
]
