"
The D3DebugConfiguration configures a debug session providing a program to debug:
	- `origin`		<String> 		a git url for a working version of the program
	- `modified`		<String>		a git url for a non-working version of the program
"
Class {
	#name : 'D3DebugConfiguration',
	#superclass : 'Object',
	#traits : 'D3TDataObject',
	#classTraits : 'D3TDataObject classTrait',
	#instVars : [
		'userId',
		'origin',
		'modified'
	],
	#category : 'D3-WebAPI-data-model-configuration',
	#package : 'D3-WebAPI',
	#tag : 'data-model-configuration'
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

{ #category : 'accessing' }
D3DebugConfiguration >> userId [

	^ userId
]

{ #category : 'accessing' }
D3DebugConfiguration >> userId: anObject [

	userId := anObject
]
