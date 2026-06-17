Class {
	#name : 'D3WebAPIExampleDebugger',
	#superclass : 'Object',
	#traits : 'D3TDebugger',
	#classTraits : 'D3TDebugger classTrait',
	#instVars : [
		'result',
		'exampleData'
	],
	#category : 'D3-WebAPI-Tests-helpers',
	#package : 'D3-WebAPI-Tests',
	#tag : 'helpers'
}

{ #category : 'as yet unclassified' }
D3WebAPIExampleDebugger class >> exampleData [

	^ D3DebugResponse new fromJSON: 'jsondata.json' asFileReference contents
]

{ #category : 'api' }
D3WebAPIExampleDebugger >> debugConfiguration: aD3DebugConfiguration [

	result := aD3DebugConfiguration.
	^result
]

{ #category : 'accessing' }
D3WebAPIExampleDebugger >> exampleData [
	^exampleData ifNil:[exampleData := self class exampleData]
]

{ #category : 'api' }
D3WebAPIExampleDebugger >> requestDivergences: aD3DivergenceFilter [

	result := aD3DivergenceFilter 
]

{ #category : 'accessing' }
D3WebAPIExampleDebugger >> result [

	^ result
]
