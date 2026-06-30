Class {
	#name : 'BaselineOfD3WebAPI',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfD3WebAPI',
	#package : 'BaselineOfD3WebAPI'
}

{ #category : 'baselines' }
BaselineOfD3WebAPI >> baseline: spec [

	<baseline>
	spec for: #common do: [
			spec postLoadDoIt: #postLoad.
			spec
				baseline: 'JacksonWriter'
				with: [
				spec repository: 'github://Modest-Project/PharoJackson:main/src' ].

			spec package: 'D3-WebAPI' with: [
					spec repository:
						'github://Divergence-Driven-Debugging/D3-WebAPI-Implementation:main/pharo' ].

			spec package: 'D3-WebAPI-Tests' with: [
					spec
						requires: 'D3-WebAPI';
						repository:
							'github://Divergence-Driven-Debugging/D3-WebAPI-Implementation:main/pharo' ] ]
]

{ #category : 'baselines' }
BaselineOfD3WebAPI >> postLoad [
	JacksonWriter compile: 'writeObject: object do: block
	"<Generated>"

	self with: object do: [
			| position |
			writeStream nextPutAll: ''{''.
			position := writeStream position.
			block value.
		writeStream nextPut: $} ]'.
	
JacksonWriter compile: 'writeClass: aClass
	"<Generated>"
	writeStream nextPutAll: ''{"name":"''.
	writeStream nextPutAll: aClass name.
	writeStream nextPutAll: ''"}'''.

JacksonWriter compile: 'encodeList: elements
	"<Generated>"
	writeStream nextPut: $[.
	elements do: [ :each |
			self nextPut: each.
			each = elements last ifFalse: [ writeStream nextPut: $, ] ].
	writeStream nextPut: $]'.
]
