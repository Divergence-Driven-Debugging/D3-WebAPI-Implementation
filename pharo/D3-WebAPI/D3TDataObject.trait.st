"
I define what data objects should do:
- serialization/materialization
- initialization 
"
Trait {
	#name : 'D3TDataObject',
	#category : 'D3-WebAPI-data-model',
	#package : 'D3-WebAPI',
	#tag : 'data-model'
}

{ #category : 'initialization' }
D3TDataObject >> readFromDictionary: aDictionary [

	self class instVarNames do: [ :ivn |
		self perform: ivn asSymbol asMutator with: (aDictionary at: ivn) ]
]
