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

{ #category : 'pagination' }
D3WebAPIExampleDebugger >> buildFlowDivergencesPages [
	"Should return a dictionary whose keys are page numbers, each page contains a list of `self pageSize` elements."

	flowDivergencesPages := Dictionary new.
	self
		buildPagesIn: flowDivergencesPages
		from: self exampleData flowDivergences
]

{ #category : 'pagination' }
D3WebAPIExampleDebugger >> buildMetadata [

	^ D3DebugResponseMetaData new
		  language: #python;
		  yourself
]

{ #category : 'pagination' }
D3WebAPIExampleDebugger >> buildPagesIn: aDictionary from: collection [
	"Should return a dictionary whose keys are page numbers, each page contains a list of `self pageSize` elements."

	| nbPages current index |
	nbPages := (collection size / 500) max: 1.
	current := 0.
	index := 1.
	nbPages timesRepeat: [
			aDictionary
				at: index
				put: (collection copyFrom: current + 1 to: ((current + 500) min: collection size) ).

			current := current + 500.
			index := index + 1 ]
]

{ #category : 'pagination' }
D3WebAPIExampleDebugger >> buildStateDivergencesPages [
	"Should return a dictionary whose keys are page numbers, each page contains a list of `self pageSize` elements."

	stateDivergencesPages := Dictionary new.
	self
		buildPagesIn: stateDivergencesPages
		from: self exampleData stateDivergences
]

{ #category : 'pagination' }
D3WebAPIExampleDebugger >> buildV1FramePages [
	"Should return a dictionary whose keys are page numbers, each page contains a list of `self pageSize` elements."

	v1FramePages := Dictionary new.
	self buildPagesIn: v1FramePages from: self exampleData v1 frames
]

{ #category : 'pagination' }
D3WebAPIExampleDebugger >> buildV2FramePages [
	"Should return a dictionary whose keys are page numbers, each page contains a list of `self pageSize` elements."

	v2FramePages := Dictionary new.
	self buildPagesIn: v2FramePages from: self exampleData v2 frames
]

{ #category : 'api' }
D3WebAPIExampleDebugger >> debugConfiguration: aD3DebugConfiguration [

	result := D3DebugResponse new.
	self requestFramePagesAt: 1 for: result.
	self requestFlowDivergencesPagesAt: 1 for: result.
	self requestStateDivergencesPagesAt: 1 for: result.
	result metadata: self buildMetadata.
	^ result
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
