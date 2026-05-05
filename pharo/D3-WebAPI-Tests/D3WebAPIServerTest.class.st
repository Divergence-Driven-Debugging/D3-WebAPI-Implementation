Class {
	#name : 'D3WebAPIServerTest',
	#superclass : 'TestCase',
	#category : 'D3-WebAPI-Tests',
	#package : 'D3-WebAPI-Tests'
}

{ #category : 'running' }
D3WebAPIServerTest >> setUp [

	super setUp.
	D3WebAPIServer stopAll
]

{ #category : 'tests' }
D3WebAPIServerTest >> testDefaultDelegate [

	| server |
	server := D3WebAPIServer start.
	self
		assert: server delegate class
		identicalTo: D3WebAPIServerDelegate
]

{ #category : 'tests' }
D3WebAPIServerTest >> testStartOn [

	| server |
	server := D3WebAPIServer startOn: 1313.
	self assert: server isRunning.
	self assert: server isListening.
	self assert: server port equals: 1313
]

{ #category : 'tests' }
D3WebAPIServerTest >> testStartStop [

	| server |
	server := D3WebAPIServer start.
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
