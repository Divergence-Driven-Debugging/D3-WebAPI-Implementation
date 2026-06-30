Class {
	#name : 'D3WebAPIServerTest',
	#superclass : 'TestCase',
	#instVars : [
		'client',
		'server',
		'debugger'
	],
	#category : 'D3-WebAPI-Tests-tests',
	#package : 'D3-WebAPI-Tests',
	#tag : 'tests'
}

{ #category : 'helpers' }
D3WebAPIServerTest >> createClient [

	client := ZnClient new
		          systemPolicy;
		          beOneShot;
		          host: 'localhost';
		          port: 1312;
		          accept: ZnMimeType applicationJson;
		          http;
		          contentReader: [ :entity | entity ];
		          ifFail: [ :exception |
			          self inform: 'I am sorry: ' , exception printString ]
]

{ #category : 'helpers' }
D3WebAPIServerTest >> createServer [

	server := D3WebAPIServer start.
	server debugger: (debugger := D3WebAPIExampleDebugger new buildPages; yourself)
]

{ #category : 'data examples' }
D3WebAPIServerTest >> debugExample [

	^ D3DebugConfiguration new
		  userId: 'id';
		  origin: 'o';
		  modified: 'm';
		  yourself
]

{ #category : 'data examples' }
D3WebAPIServerTest >> divergenceExample [

	^ D3DivergenceFilter new
		  type: 'flow';
		  yourself
]

{ #category : 'data examples' }
D3WebAPIServerTest >> jsonDebugExample [

	^ self debugExample toJSON
]

{ #category : 'data examples' }
D3WebAPIServerTest >> jsonDivergenceExample [

	^ self divergenceExample toJSON
]

{ #category : 'running' }
D3WebAPIServerTest >> setUp [

	super setUp.
	D3WebAPIServer stopAll.
	self createClient.
	self createServer
]

{ #category : 'running' }
D3WebAPIServerTest >> tearDown [

	D3WebAPIServer stopAll.
	server := nil.
	debugger := nil.
	super tearDown
]

{ #category : 'tests' }
D3WebAPIServerTest >> testDebugRoute [

	client post: 'debug' contents: self jsonDebugExample.
	self halt.
	self assert: client response statusLine equals: ZnStatusLine ok.
	self assert: debugger result userId equals: self debugExample userId.
	self
		assert: debugger result class
		identicalTo: self debugExample class.
	self assert: debugger result origin equals: self debugExample origin.
	self
		assert: debugger result modified
		equals: self debugExample modified
]

{ #category : 'tests' }
D3WebAPIServerTest >> testDefaultDelegate [

	self
		assert: server delegate class
		identicalTo: D3WebAPIServerDelegate
]

{ #category : 'tests' }
D3WebAPIServerTest >> testDivergencesRoute [

	client get: 'divergences/flow'.
	self assert: client response statusLine equals: ZnStatusLine ok.
	self
		assert: debugger result class
		identicalTo: self divergenceExample class.
	self assert: debugger result type equals: D3DivergenceFilter flow type.
	
	client get: 'divergences/state'.
	self assert: client response statusLine equals: ZnStatusLine ok.
	self
		assert: debugger result class
		identicalTo: self divergenceExample class.
	self assert: debugger result type equals: D3DivergenceFilter state type.
	
	client get: 'divergences'.
	self assert: client response statusLine equals: ZnStatusLine ok.
	self
		assert: debugger result class
		identicalTo: self divergenceExample class.
	self assert: debugger result type equals: D3DivergenceFilter all type.
	
	client get: 'divergences/any'.
	self assert: client response statusLine equals: ZnStatusLine internalServerError
	
	
]

{ #category : 'tests' }
D3WebAPIServerTest >> testStackRoute [

	| response |
	client get: 'stack?page=1'.

	response := D3DebugResponse new readFromDictionary:
		            (STONJSON fromString: client response contents).

	self assert: client response statusLine equals: ZnStatusLine ok.
	self assert: debugger result userId equals: self debugExample userId.
	self
		assert: debugger result class
		identicalTo: self debugExample class.
	self assert: debugger result origin equals: self debugExample origin.
	self
		assert: debugger result modified
		equals: self debugExample modified
]

{ #category : 'tests' }
D3WebAPIServerTest >> testStartOn [

	server := D3WebAPIServer startOn: 1313.
	self assert: server isRunning.
	self assert: server isListening.
	self assert: server port equals: 1313
]

{ #category : 'tests' }
D3WebAPIServerTest >> testStartStop [

	self assert: server isRunning.
	server stop.
	self deny: server isRunning
]

{ #category : 'tests' }
D3WebAPIServerTest >> testStopAll [

	| server1 server2 |
	server1 := D3WebAPIServer startOn: 1313.
	server2 := D3WebAPIServer startOn: 1314.
	D3WebAPIServer stopAll.
	self deny: server1 isRunning.
	self deny: server2 isRunning
]
