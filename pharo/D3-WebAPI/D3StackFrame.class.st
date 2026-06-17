"
I am a trace of a stack frame, with a unique **id**, a **displayName** for the client and a string representing the frame's **sourceCode**.
"
Class {
	#name : 'D3StackFrame',
	#superclass : 'Object',
	#traits : 'D3TDataObject',
	#classTraits : 'D3TDataObject classTrait',
	#instVars : [
		'id',
		'displayName',
		'sourceCode'
	],
	#category : 'D3-WebAPI-data-model-responses',
	#package : 'D3-WebAPI',
	#tag : 'data-model-responses'
}

{ #category : 'accessing' }
D3StackFrame >> displayName [

	^ displayName
]

{ #category : 'accessing' }
D3StackFrame >> displayName: anObject [

	displayName := anObject
]

{ #category : 'accessing' }
D3StackFrame >> id [

	^ id
]

{ #category : 'accessing' }
D3StackFrame >> id: anObject [

	id := anObject
]

{ #category : 'accessing' }
D3StackFrame >> sourceCode [

	^ sourceCode
]

{ #category : 'accessing' }
D3StackFrame >> sourceCode: anObject [

	sourceCode := anObject
]
