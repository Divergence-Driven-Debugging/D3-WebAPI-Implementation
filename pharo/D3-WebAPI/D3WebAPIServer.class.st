"
I am a REST HTTP server that implements the D3 web API.
"
Class {
	#name : 'D3WebAPIServer',
	#superclass : 'Object',
	#instVars : [
		'server',
		'delegate'
	],
	#category : 'D3-WebAPI-server',
	#package : 'D3-WebAPI',
	#tag : 'server'
}

{ #category : 'configuration' }
D3WebAPIServer class >> defaultPort [

	^ 1312
]

{ #category : 'start-stop' }
D3WebAPIServer class >> start [

	<script>
	^ self startOn: self defaultPort
]

{ #category : 'start-stop' }
D3WebAPIServer class >> startOn: aPort [

	<script>
	^ self new
		  start: aPort;
		  yourself
]

{ #category : 'start-stop' }
D3WebAPIServer class >> stopAll [

	<script>
	self allInstancesDo: #stop
]

{ #category : 'accessing' }
D3WebAPIServer >> debugger: aDebugger [
	server delegate d3DebuggerBackEnd: aDebugger 
]

{ #category : 'testing' }
D3WebAPIServer >> isListening [
	^server isListening 
]

{ #category : 'testing' }
D3WebAPIServer >> isRunning [
	^server isRunning
]

{ #category : 'accessing' }
D3WebAPIServer >> port [
	^server port
]

{ #category : 'start-stop' }
D3WebAPIServer >> start: aPort [

	server := ZnServer on: aPort.
	server delegate: D3WebAPIServerDelegate new.
	server start
]

{ #category : 'start-stop' }
D3WebAPIServer >> stop [

	server stop
]
