"
I transmit D3 web api calls to a D3 back end (typically, a debugger), who'se in charge of answering these API calls.
"
Class {
	#name : 'D3WebAPIServerDelegate',
	#superclass : 'ZnDefaultServerDelegate',
	#instVars : [
		'd3DebuggerBackEnd'
	],
	#category : 'D3-WebAPI',
	#package : 'D3-WebAPI'
}

{ #category : 'initialization' }
D3WebAPIServerDelegate >> initialize [

	self flag: 'Erasing mapping from super class'.
	self map: 'index' to: #handleRequest:
]
