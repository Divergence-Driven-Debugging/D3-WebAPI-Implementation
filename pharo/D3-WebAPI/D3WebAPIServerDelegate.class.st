"
I transmit D3 web api calls to a D3 back end (typically, a debugger), who'se in charge of answering these API calls.
"
Class {
	#name : 'D3WebAPIServerDelegate',
	#superclass : 'ZnDefaultServerDelegate',
	#instVars : [
		'd3DebuggerBackEnd'
	],
	#category : 'D3-WebAPI-server',
	#package : 'D3-WebAPI',
	#tag : 'server'
}

{ #category : 'accessing' }
D3WebAPIServerDelegate >> d3DebuggerBackEnd: anObject [

	d3DebuggerBackEnd := anObject
]

{ #category : 'responses' }
D3WebAPIServerDelegate >> debug: request [

	| dataDict dataObject |
	dataDict := STON fromString: request contents.

	dataObject := (Smalltalk at: (dataDict at: '@type') asSymbol) new.
	dataObject readFromDictionary: dataDict.
	d3DebuggerBackEnd debugConfiguration: dataObject.

	^ ZnResponse ok: (ZnEntity json: request contents)
]

{ #category : 'initialization' }
D3WebAPIServerDelegate >> initialize [

	self map: 'debug' to: #debug:
]
