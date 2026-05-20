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
	#category : 'D3-WebAPI-data-model-configuration',
	#package : 'D3-WebAPI',
	#tag : 'data-model-configuration'
}

{ #category : 'accessing' }
D3DivergenceFilter class >> all [

	^ self new type: #all
]

{ #category : 'accessing' }
D3DivergenceFilter class >> flow [

	^ self new type: #flow
]

{ #category : 'accessing' }
D3DivergenceFilter class >> state [

	^ self new type: #state
]

{ #category : 'accessing' }
D3DivergenceFilter >> type [

	^ type
]

{ #category : 'accessing' }
D3DivergenceFilter >> type: anObject [

	type := anObject
]
