-- trureturing-ref: 5c944556f920f3b2806b458e82866ad0544e7b5b
import Target
import D5.S3.AnalyticClosure.OeisA023433ExactConstant

open D5.S3.AnalyticClosure.OeisA023433ExactConstant

theorem wishpool_solution : wishpool_target_prop := by
  obtain ⟨hEquation, hUnique, hRoot, hLimit⟩ :=
    D5.S3.AnalyticClosure.OeisA023433ExactConstant.result
  unfold wishpool_target_prop
  refine ⟨?_, hRoot, ?_⟩
  · exact ⟨generatingFunction, hEquation, hUnique⟩
  · intro A d hA hd
    unfold OeisA023433.IsGrowthRoot at hd
    rcases hd with ⟨hdGt, hdPolynomial⟩
    have hSeries : A = generatingFunction := hUnique A hA
    subst A
    exact hLimit d hdGt hdPolynomial
