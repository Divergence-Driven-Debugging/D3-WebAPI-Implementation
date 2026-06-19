"
I transmit D3 web api calls to a D3 back end (typically, a debugger), who'se in charge of answering these API calls.
"
Class {
	#name : 'D3WebAPIServerDelegate',
	#superclass : 'ZnDefaultServerDelegate',
	#instVars : [
		'd3DebuggerBackEnd',
		'postResources',
		'getResources',
		'methodMap'
	],
	#category : 'D3-WebAPI-server',
	#package : 'D3-WebAPI',
	#tag : 'server'
}

{ #category : 'accessing' }
D3WebAPIServerDelegate >> d3DebuggerBackEnd: anObject [

	d3DebuggerBackEnd := anObject
]

{ #category : 'routes' }
D3WebAPIServerDelegate >> debug: request [

	| debugConfiguration |
	debugConfiguration := D3DebugConfiguration new fromJSON:
		                      request contents.

	^ ZnResponse ok: (ZnEntity json: (JacksonWriter serialize:
				    (d3DebuggerBackEnd debugConfiguration: debugConfiguration)))
]

{ #category : 'routes' }
D3WebAPIServerDelegate >> divergences: request [

	| segments divergenceFilter |
	segments := request uri segments.
	segments removeFirst.

	divergenceFilter := segments
		                    ifEmpty: [ D3DivergenceFilter all ]
		                    ifNotEmpty: [ :segs |
		                    D3DivergenceFilter perform: segs first asSymbol ].

	d3DebuggerBackEnd requestDivergences: divergenceFilter.

	^ ZnResponse ok:
		  (ZnEntity json: (JacksonWriter serialize: divergenceFilter))
]

{ #category : 'resources' }
D3WebAPIServerDelegate >> getResources [

	^ getResources ifNil: [
			  getResources := {
				                  ('stack' -> #stack:).
				                  ('divergences' -> #divergences:).

				                  ('traces' -> #traces) } asDictionary ]
]

{ #category : 'public' }
D3WebAPIServerDelegate >> handleRequest: request [

	| prefix prefixHandler |
	prefix := request uri isSlash
		          ifTrue: [ prefixMap at: '/' ifAbsent: [ nil ] ]
		          ifFalse: [ request uri firstPathSegment ].

	prefixHandler := (self methodMap at: request method)
		                 at: prefix
		                 ifAbsent: [ ZnResponse badRequest: request uri ].

	^ prefixHandler isSymbol
		  ifTrue: [ self perform: prefixHandler with: request ]
		  ifFalse: [ prefixHandler value: request ]
]

{ #category : 'initialization' }
D3WebAPIServerDelegate >> initialize [

	self getResources keysAndValuesDo: [ :route :selector |
		self map: route to: selector ].
	self postResources keysAndValuesDo: [ :route :selector |
		self map: route to: selector ]
]

{ #category : 'resources' }
D3WebAPIServerDelegate >> methodMap [

	^ methodMap ifNil: [
			  methodMap := {
				               (#POST -> self postResources).
				               (#GET -> self getResources) } asDictionary ]
]

{ #category : 'resources' }
D3WebAPIServerDelegate >> postResources [

	^ postResources ifNil: [
		  postResources := { ('experiment' -> #startDebug:) } asDictionary ]
]

{ #category : 'routes' }
D3WebAPIServerDelegate >> stack: request [

	| index debugResponse |
	index := (request uri query at: 'page') asNumber.
	debugResponse := D3DebugResponse new.
	d3DebuggerBackEnd requestFramePagesAt: index for: debugResponse.
	self flag: 'if data empty => 204'.
	debugResponse inspect.
	^ ZnResponse ok:
		  (ZnEntity json: (JacksonWriter serialize: debugResponse))
]

{ #category : 'routes' }
D3WebAPIServerDelegate >> startDebug: request [

	| debugConfiguration |
	debugConfiguration := D3DebugConfiguration new fromJSON:
		                      request contents.

	^ ZnResponse ok: (ZnEntity json: (JacksonWriter serialize:
				    (d3DebuggerBackEnd debugConfiguration: debugConfiguration)))
]

{ #category : 'routes' }
D3WebAPIServerDelegate >> traces: request [

	| segments traceFilter |
	segments := request uri segments.
	self assert: segments size >= 2.
	segments removeFirst.

	traceFilter := D3TraceFilter new.
	segments do:[:s| traceFilter ].

	d3DebuggerBackEnd requestTraces: traceFilter.

	^ ZnResponse ok:
		  (ZnEntity json: (JacksonWriter serialize: traceFilter))
]
