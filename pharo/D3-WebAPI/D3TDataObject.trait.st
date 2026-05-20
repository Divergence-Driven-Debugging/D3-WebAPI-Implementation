"
I define what data objects should do:
- serialization/materialization
- initialization 
"
Trait {
	#name : 'D3TDataObject',
	#category : 'D3-WebAPI-utils',
	#package : 'D3-WebAPI',
	#tag : 'utils'
}

{ #category : 'initialization' }
D3TDataObject >> fromJSON: aJSONString [

	D3DataObjectReaderWriter readDataObject: self fromJSON: aJSONString.
	^ self
]

{ #category : 'initialization' }
D3TDataObject >> readFromDictionary: aDictionary [

	self class instVarNames do: [ :ivn |
		self perform: ivn asSymbol asMutator with: (aDictionary at: ivn) ]
]

{ #category : 'initialization' }
D3TDataObject >> toJSON [

	^ D3DataObjectReaderWriter toJSON: self
]
