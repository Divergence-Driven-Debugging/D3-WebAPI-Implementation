"
I represent a call stack trace with a unique **id** and a list of **frames**, instances of `D3StackFrame`.
"
Class {
	#name : 'D3CallStack',
	#superclass : 'Object',
	#instVars : [
		'id',
		'frames'
	],
	#category : 'D3-WebAPI-data-model-responses',
	#package : 'D3-WebAPI',
	#tag : 'data-model-responses'
}

{ #category : 'accessing' }
D3CallStack >> frames [

	^ frames ifNil: [ frames := OrderedCollection new ]
]

{ #category : 'accessing' }
D3CallStack >> frames: anObject [

	frames := anObject
]

{ #category : 'accessing' }
D3CallStack >> id [

	^ id
]

{ #category : 'accessing' }
D3CallStack >> id: anObject [

	id := anObject
]
