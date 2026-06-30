"
State divergences are specified by an **originalPosition** and a **modifiedPosition** that are **integers**, and a **context**, a formatted string that contains data about the v1 state and the v2 state.
"
Class {
	#name : 'D3StateDivergence',
	#superclass : 'D3AbstractDivergence',
	#instVars : [
		'originalPosition',
		'modifiedPosition',
		'context'
	],
	#category : 'D3-WebAPI-data-model-responses',
	#package : 'D3-WebAPI',
	#tag : 'data-model-responses'
}

{ #category : 'accessing' }
D3StateDivergence >> context [

	^ context
]

{ #category : 'accessing' }
D3StateDivergence >> context: anObject [

	context := anObject
]

{ #category : 'accessing' }
D3StateDivergence >> modifiedPosition [

	^ modifiedPosition
]

{ #category : 'accessing' }
D3StateDivergence >> modifiedPosition: anObject [

	modifiedPosition := anObject
]

{ #category : 'accessing' }
D3StateDivergence >> originalPosition [

	^ originalPosition
]

{ #category : 'accessing' }
D3StateDivergence >> originalPosition: anObject [

	originalPosition := anObject
]

{ #category : 'initialization' }
D3StateDivergence >> readFromDictionary: aDictionary [

	super readFromDictionary: aDictionary.
	originalPosition := aDictionary at: #originalPosition.
	modifiedPosition := aDictionary at: #modifiedPosition
]
