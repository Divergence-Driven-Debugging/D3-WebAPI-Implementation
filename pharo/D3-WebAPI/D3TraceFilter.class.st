"
Specify a trace to filter and retrieve.
"
Class {
	#name : 'D3TraceFilter',
	#superclass : 'Object',
	#traits : 'D3TDataObject',
	#classTraits : 'D3TDataObject classTrait',
	#instVars : [
		'version',
		'id',
		'state'
	],
	#category : 'D3-WebAPI-data-model-configuration',
	#package : 'D3-WebAPI',
	#tag : 'data-model-configuration'
}

{ #category : 'accessing' }
D3TraceFilter >> id [

	^ id
]

{ #category : 'accessing' }
D3TraceFilter >> id: anObject [

	id := anObject
]

{ #category : 'accessing' }
D3TraceFilter >> state [

	^ state ifNil: [ state := false ]
]

{ #category : 'accessing' }
D3TraceFilter >> state: anObject [

	state := anObject
]

{ #category : 'accessing' }
D3TraceFilter >> version [

	^ version
]

{ #category : 'accessing' }
D3TraceFilter >> version: anObject [

	version := anObject
]
