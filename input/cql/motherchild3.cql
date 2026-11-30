library motherchild3 version '1.0.0'

using FHIR version '4.0.1'

include FHIRHelpers version '4.0.1' called FHIRHelpers

context Patient

define "Mother RelatedPersons":
  [RelatedPerson] RP
    with Patient.link L
      such that Last(Split(L.other.reference.value, '/')) = RP.id.value

define "Child Patients":
  distinct (
    [Patient] CP
      with "Mother RelatedPersons" RP
       such that Last(Split(RP.patient.reference.value, '/')) = CP.id.value
  )

define "Number of Children":
  Count("Child Patients")

define "Child Conditions":
  Flatten("Child Patients" CP return [CP -> Condition])

define function "Jaundice Conditions For"(P Patient):
  [P -> Condition] C
    where exists (
      C.code.coding X
        where X.system.value = 'http://snomed.info/sct'
          and X.code.value = '18165001'
    )

define "Children With Jaundice":
  "Child Patients" CP
    where exists "Jaundice Conditions For"(CP)

define "Number of Children With Jaundice":
  Count("Children With Jaundice")