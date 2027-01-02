Extension { #name : 'FFIMacLibraryFinder' }

{ #category : '*DeNigrisPreferences-Core' }
FFIMacLibraryFinder >> basePaths [
	| vmDirectory |
	"Only absolute path strings are needed. Avoid rebuilding a locator at each parent."
	vmDirectory := Smalltalk vm binary resolve parent.
	^ {
		Smalltalk imageDirectory fullName.
		(vmDirectory / 'Plugins') fullName.
		(vmDirectory parent / 'Resources' / 'lib') fullName }
]
