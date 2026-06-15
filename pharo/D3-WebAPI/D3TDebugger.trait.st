"
I specify how I want to communicate with a back end.
To be eligible as a D3 web API back end, the back end must use me.
"
Trait {
	#name : 'D3TDebugger',
	#instVars : [
		'flowDivergencesPages',
		'stateDivergencesPages',
		'v1FramePages',
		'v2FramePages'
	],
	#category : 'D3-WebAPI-backend-requests',
	#package : 'D3-WebAPI',
	#tag : 'backend-requests'
}

{ #category : 'pagination' }
D3TDebugger >> buildFlowDivergencesPages [
	"Should return a dictionary whose keys are page numbers, each page contains a list of `self pageSize` elements."

	^ self explicitRequirement
]

{ #category : 'pagination' }
D3TDebugger >> buildPages [

	flowDivergencesPages := self buildFlowDivergencesPages.
	stateDivergencesPages := self buildStateDivergencesPages.
	v1FramePages := self buildV1FramePages.
	v2FramePages := self buildV2FramePages.
]

{ #category : 'pagination' }
D3TDebugger >> buildStateDivergencesPages [
	"Should return a dictionary whose keys are page numbers, each page contains a list of `self pageSize` elements."

	^ self explicitRequirement
]

{ #category : 'pagination' }
D3TDebugger >> buildV1FramePages [
	"Should return a dictionary whose keys are page numbers, each page contains a list of `self pageSize` elements."

	^ self explicitRequirement
]

{ #category : 'pagination' }
D3TDebugger >> buildVFramePages [
	"Shou2ld return a dictionary whose keys are page numbers, each page contains a list of `self pageSize` elements."

	^ self explicitRequirement
]

{ #category : 'api' }
D3TDebugger >> debugConfiguration: aD3DebugConfiguration [

	^ self explicitRequirement
]

{ #category : 'pagination' }
D3TDebugger >> pageSize [

	^ 500
]

{ #category : 'api' }
D3TDebugger >> requestDivergences: aD3DivergenceFilter [

	^ self explicitRequirement
]

{ #category : 'pagination' }
D3TDebugger >> requestFlowDivergencesPagesAt: aFrameIndex for: aDebugResponse [

	aDebugResponse flowDivergences:
		(flowDivergencesPages at: aFrameIndex ifAbsent: [ #(  ) ])
]

{ #category : 'pagination' }
D3TDebugger >> requestFramePagesAt: aFrameIndex for: aDebugResponse [

	| v1Frames v2Frames |
	v1Frames := v1FramePages at: aFrameIndex ifAbsent: [ #(  ) ].
	v2Frames := v2FramePages at: aFrameIndex ifAbsent: [ #(  ) ].
	aDebugResponse v1: v1Frames.
	aDebugResponse v2: v2Frames
]

{ #category : 'pagination' }
D3TDebugger >> requestStateDivergencesPagesAt: aFrameIndex for: aDebugResponse [

	aDebugResponse stateDivergences:
		(stateDivergencesPages at: aFrameIndex ifAbsent: [ #(  ) ])
]
