/- SPDX-License-Identifier: MIT -/
module

public import SharpCalabiProfileImpl.Results.SharpCalabiProfile.Statement
import SharpCalabiProfileImpl.Results.SharpCalabiProfile.Bound
import SharpCalabiProfileImpl.Results.SharpCalabiProfile.Sharpness

namespace SharpCalabiProfileImpl.Results.SharpCalabiProfile

public theorem sharp_calabi_profile : Claim.sharp_calabi_profile := by
  intro r a b hr ha hab hb
  let w : Window := ⟨r, a, b, hr, ha, hab, hb⟩
  exact ⟨fun _ hK => w.upper hK, fun _ hc => w.sharp hc⟩

end SharpCalabiProfileImpl.Results.SharpCalabiProfile
