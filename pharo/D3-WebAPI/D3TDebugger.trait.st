"
I specify how I want to communicate with a back end.
To be eligible as a D3 web API back end, the back end must use me.
"
Trait {
	#name : 'D3TDebugger',
	#category : 'D3-WebAPI-backend-requests',
	#package : 'D3-WebAPI',
	#tag : 'backend-requests'
}

{ #category : 'api' }
D3TDebugger >> debugConfiguration: aD3DebugConfiguration [

	^ self explicitRequirement
]

{ #category : 'api' }
D3TDebugger >> requestDivergences: aD3DivergenceFilter [

	^ self explicitRequirement
]
