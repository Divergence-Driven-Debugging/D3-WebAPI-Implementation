"
Specify a type of divergence ('all'|'flow'|'state') to retrieve.
"
Class {
	#name : 'D3DivergenceFilter',
	#superclass : 'Object',
	#traits : 'D3TDataObject',
	#classTraits : 'D3TDataObject classTrait',
	#instVars : [
		'type'
	],
	#category : 'D3-WebAPI-data-model',
	#package : 'D3-WebAPI',
	#tag : 'data-model'
}

{ #category : 'accessing' }
D3DivergenceFilter >> type [

	^ type
]

{ #category : 'accessing' }
D3DivergenceFilter >> type: anObject [

	type := anObject
]
