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

	| debugConfiguration  |
	debugConfiguration := D3DataObjectReaderWriter fromJSON: request contents.
	d3DebuggerBackEnd debugConfiguration: debugConfiguration.

	^ ZnResponse ok: (ZnEntity json: request contents)
]

{ #category : 'responses' }
D3WebAPIServerDelegate >> divergences: request [

	| divergenceFilter |
	divergenceFilter := D3DataObjectReaderWriter fromJSON:
		                    request contents.
	d3DebuggerBackEnd requestDivergences: divergenceFilter.

	^ ZnResponse ok: (ZnEntity json: request contents)
]

{ #category : 'initialization' }
D3WebAPIServerDelegate >> initialize [

	self map: 'debug' to: #debug:.
	self map: 'divergences' to: #divergences:
]
