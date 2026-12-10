-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Quantum.Magic.ErewGoldsteinSICStabilizerRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro htarget
  apply D5.S3.Quantum.Magic.ErewGoldsteinSICStabilizerRefutation.result
  intro d hd
  letI : NeZero d := ⟨hd.ne_zero⟩
  intro ψ hψ
  obtain ⟨hnorm, S, hsub, _, _, _, _, _, hfixed⟩ := htarget d hd ψ hψ
  exact ⟨hnorm, S, hsub, hfixed⟩
