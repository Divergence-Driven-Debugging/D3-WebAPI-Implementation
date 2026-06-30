"
Flow divergences are specified by an **originalPosition** and a **modifiedPosition**, instances of `D3DivergencePosition`.
"
Class {
	#name : 'D3FlowDivergence',
	#superclass : 'D3AbstractDivergence',
	#instVars : [
		'originalPosition',
		'modifiedPosition'
	],
	#category : 'D3-WebAPI-data-model-responses',
	#package : 'D3-WebAPI',
	#tag : 'data-model-responses'
}

{ #category : 'accessing' }
D3FlowDivergence >> modifiedPosition [

	^ modifiedPosition
]

{ #category : 'accessing' }
D3FlowDivergence >> modifiedPosition: anObject [

	modifiedPosition := anObject
]

{ #category : 'accessing' }
D3FlowDivergence >> originalPosition [

	^ originalPosition
]

{ #category : 'accessing' }
D3FlowDivergence >> originalPosition: anObject [

	originalPosition := anObject
]

{ #category : 'initialization' }
D3FlowDivergence >> readFromDictionary: aDictionary [

	super readFromDictionary: aDictionary. 
	originalPosition := D3DivergencePosition new readFromDictionary:
		                    (aDictionary at: #originalPosition).
	modifiedPosition := D3DivergencePosition new readFromDictionary:
		                    (aDictionary at: #modifiedPosition)
]
