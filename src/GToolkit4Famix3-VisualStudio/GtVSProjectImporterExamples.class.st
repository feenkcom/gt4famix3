"
I show VSProjectImporter reading the compiled and included files of a Visual Studio project.
"
Class {
	#name : #GtVSProjectImporterExamples,
	#superclass : #Object,
	#category : #'GToolkit4Famix3-VisualStudio-Examples'
}

{ #category : #examples }
GtVSProjectImporterExamples >> projectWithACompiledAndAnIncludedFile [
	"The files of a project are the Include attributes of its ClCompile and ClInclude elements"

	<gtExample>
	<return: #VSProjectImporter>
	| directory importer |
	directory := FileLocator temp asFileReference / ('gt-vs-project-' , UUID new asString36).
	directory ensureCreateDirectory.
	[ (directory / 'a.cpp') writeStreamDo: [ :aStream | aStream nextPutAll: 'int main() { return 0; }' ].
	(directory / 'a.h') writeStreamDo: [ :aStream | aStream nextPutAll: '#pragma once' ].
	(directory / 'proj.vcxproj')
		writeStreamDo: [ :aStream | aStream nextPutAll: '<?xml version="1.0" encoding="utf-8"?>
<Project DefaultTargets="Build" xmlns="http://schemas.microsoft.com/developer/msbuild/2003">
  <ItemGroup><ClCompile Include="a.cpp" /></ItemGroup>
  <ItemGroup><ClInclude Include="a.h" /></ItemGroup>
</Project>' ].
	importer := VSProjectImporter new.
	importer importFromDirectory: directory.
	self assert: importer projects size equals: 1.
	self assert: (importer instVarNamed: 'compilations') size equals: 1.
	self assert: (importer instVarNamed: 'includes') size equals: 1.
	self assert: importer projects first includedFiles size equals: 1 ]
		ensure: [ directory ensureDeleteAll ].
	^ importer
]
