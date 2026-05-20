"
I represent a D3 query:

```json
{
  ""query"": ""string"",
  ""executionPointId"": ""string"",
  ""method"": ""string"",
  ""classReference"": ""string"",
  ""objectReference"": ""string""
}
```
"
Class {
	#name : 'D3Query',
	#superclass : 'Object',
	#traits : 'D3TDataObject',
	#classTraits : 'D3TDataObject classTrait',
	#instVars : [
		'query',
		'executionPointId',
		'method',
		'classReference',
		'objectReference'
	],
	#category : 'D3-WebAPI-data-model-queries',
	#package : 'D3-WebAPI',
	#tag : 'data-model-queries'
}

{ #category : 'accessing' }
D3Query >> classReference [

	^ classReference
]

{ #category : 'accessing' }
D3Query >> classReference: anObject [

	classReference := anObject
]

{ #category : 'accessing' }
D3Query >> executionPointId [

	^ executionPointId
]

{ #category : 'accessing' }
D3Query >> executionPointId: anObject [

	executionPointId := anObject
]

{ #category : 'accessing' }
D3Query >> method [

	^ method
]

{ #category : 'accessing' }
D3Query >> method: anObject [

	method := anObject
]

{ #category : 'accessing' }
D3Query >> objectReference [

	^ objectReference
]

{ #category : 'accessing' }
D3Query >> objectReference: anObject [

	objectReference := anObject
]

{ #category : 'accessing' }
D3Query >> query [

	^ query
]

{ #category : 'accessing' }
D3Query >> query: anObject [

	query := anObject
]
