"
I represent a divergence, with a **displayName** for the client and a unique **id** for client-server communication.
"
Class {
	#name : 'D3AbstractDivergence',
	#superclass : 'Object',
	#traits : 'D3TDataObject',
	#classTraits : 'D3TDataObject classTrait',
	#instVars : [
		'id',
		'displayName'
	],
	#category : 'D3-WebAPI-data-model-responses',
	#package : 'D3-WebAPI',
	#tag : 'data-model-responses'
}

{ #category : 'accessing' }
D3AbstractDivergence >> displayName [

	^ displayName
]

{ #category : 'accessing' }
D3AbstractDivergence >> displayName: anObject [

	displayName := anObject
]

{ #category : 'accessing' }
D3AbstractDivergence >> id [

	^ id
]

{ #category : 'accessing' }
D3AbstractDivergence >> id: anObject [

	id := anObject
]

{ #category : 'initialization' }
D3AbstractDivergence >> readFromDictionary: aDictionary [

	id := aDictionary at: #id ifAbsent: [nil].
	displayName := aDictionary at: #displayName ifAbsent: [nil].
]
