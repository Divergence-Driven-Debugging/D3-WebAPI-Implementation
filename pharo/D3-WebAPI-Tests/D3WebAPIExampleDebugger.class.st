Class {
	#name : 'D3WebAPIExampleDebugger',
	#superclass : 'Object',
	#traits : 'D3TDebugger',
	#classTraits : 'D3TDebugger classTrait',
	#instVars : [
		'result'
	],
	#category : 'D3-WebAPI-Tests-helpers',
	#package : 'D3-WebAPI-Tests',
	#tag : 'helpers'
}

{ #category : 'api' }
D3WebAPIExampleDebugger >> debugConfiguration: aD3DebugConfiguration [

	result := aD3DebugConfiguration.
	^result
]

{ #category : 'api' }
D3WebAPIExampleDebugger >> requestDivergences: aD3DivergenceFilter [

	result := aD3DivergenceFilter 
]

{ #category : 'accessing' }
D3WebAPIExampleDebugger >> result [

	^ result
]
