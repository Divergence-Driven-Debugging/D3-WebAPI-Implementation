"
I hold metadata to pass server configuration to a client:
- **language** is the programming language in which the debugged prorgram is written into
"
Class {
	#name : 'D3DebugResponseMetaData',
	#superclass : 'Object',
	#traits : 'D3TDataObject',
	#classTraits : 'D3TDataObject classTrait',
	#instVars : [
		'language'
	],
	#category : 'D3-WebAPI-backend-responses',
	#package : 'D3-WebAPI',
	#tag : 'backend-responses'
}

{ #category : 'accessing' }
D3DebugResponseMetaData >> language [

	^ language
]

{ #category : 'accessing' }
D3DebugResponseMetaData >> language: anObject [

	language := anObject
]
