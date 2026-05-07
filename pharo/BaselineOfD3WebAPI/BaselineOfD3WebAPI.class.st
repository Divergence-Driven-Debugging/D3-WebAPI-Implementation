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
