"
I am a REST HTTP server that implements the D3 web API.
"
Class {
	#name : 'D3WebAPIServer',
	#superclass : 'Object',
	#classInstVars : [
		'instance'
	],
	#category : 'D3-WebAPI',
	#package : 'D3-WebAPI'
}

{ #category : 'configuration' }
D3WebAPIServer class >> defaultPort [

	^ 1312
]

{ #category : 'start-stop' }
D3WebAPIServer class >> stop [

	<script>
	instance ifNil: [
			self error: 'No instance of the D3 Web API is running. Use '
				, (self class >> #start) name.
			^ self ].

	instance stop.
	instance := nil
]
