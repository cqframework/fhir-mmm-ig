
library childmother version '1.0.0'

using FHIR version '4.0.1'

include FHIRHelpers version '4.0.1' called FHIRHelpers

valueset "Hypertensive Disorders of Pregnancy ICD":
  'http://hl7.org/fhir/us/mihr/ValueSet/hypertensive-disorders-pregnancy-ICD'

context Patient

define "Mother Related Person":
  singleton from (
    [RelatedPerson] R
      where exists (
        R.relationship.coding C
          where C.code.value = 'GESTM'
      )
  )
  

define "Mother Patient":
  singleton from (
    ["Mother Related Person" -> Patient]
  )

  /*define "Mother Patients":
    ["Mother Related Person" -> Patient] P*/

 /*define "Mother Hypertensive Conditions":
  ["Mother Patient".id.value -> Condition] C
    where C.code in "Hypertensive Disorders of Pregnancy ICD" 

define "Mother Conditions":
  ["Mother Patient".id.value -> Condition]*/

define "Mother Conditions":
    ["Mother Patient" -> Condition]