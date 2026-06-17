"
I hold **start** and **stop** indices of a control flow divergence in a call stack.
"
Class {
	#name : 'D3DivergencePosition',
	#superclass : 'Object',
	#traits : 'D3TDataObject',
	#classTraits : 'D3TDataObject classTrait',
	#instVars : [
		'start',
		'stop'
	],
	#category : 'D3-WebAPI-data-model-responses',
	#package : 'D3-WebAPI',
	#tag : 'data-model-responses'
}

{ #category : 'accessing' }
D3DivergencePosition >> start [

	^ start
]

{ #category : 'accessing' }
D3DivergencePosition >> start: anObject [

	start := anObject
]

{ #category : 'accessing' }
D3DivergencePosition >> stop [

	^ stop
]

{ #category : 'accessing' }
D3DivergencePosition >> stop: anObject [

	stop := anObject
]
