"
I read and write D3TDataObject user instances from/to JSON.
"
Class {
	#name : 'D3DataObjectReaderWriter',
	#superclass : 'Object',
	#category : 'D3-WebAPI-data-model',
	#package : 'D3-WebAPI',
	#tag : 'data-model'
}

{ #category : 'instance creation' }
D3DataObjectReaderWriter class >> fromJSON: aJsonString [

	| dataDict dataObject |
	dataDict := STON fromString: aJsonString.
	dataObject := (Smalltalk at: (dataDict at: '@type') asSymbol) new.
	dataObject readFromDictionary: dataDict.
	^ dataObject
]

{ #category : 'instance creation' }
D3DataObjectReaderWriter class >> toJSON: aD3DataObject [

	^ JacksonWriter serialize: aD3DataObject
]
