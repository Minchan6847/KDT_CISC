# `tools_cisc/vcs/src_mod/` — not included

Expected contents: `saed32nm*_recrem_fixed.v` — copies of the SAED32 cell models in which the recovery/removal timing checks were modified for gate-level simulation with SDF. Because they are derived from the EDK, they are not included — but the conversion script `convert_recrem_fixed.py` is. Copy the original models into this folder and run `python3 convert_recrem_fixed.py` here to regenerate them.

This repository does not redistribute the **Synopsys SAED32 Educational Design Kit (EDK)** or any files derived from it, because the kit's license does not permit redistribution.
To run the flow, obtain the SAED32 EDK through the Synopsys University Program and place the files here. All scripts reference this location by relative path, so no script changes are needed.

---

들어갈 내용: `saed32nm*_recrem_fixed.v` — SDF gate-level simulation을 위해 SAED32 셀 모델의 recovery/removal timing check를 수정한 사본. EDK 파생물이라 결과물은 포함하지 않고, 변환 스크립트 `convert_recrem_fixed.py`만 포함함. 원본 모델을 이 폴더에 복사한 뒤 여기서 `python3 convert_recrem_fixed.py`를 실행하면 다시 생성됨.

이 저장소는 라이선스상 재배포할 수 없는 **Synopsys SAED32 EDK** 및 그 파생 파일을 포함하지 않습니다.
Flow를 실행하려면 Synopsys University Program을 통해 SAED32 EDK를 받아 이 위치에 두면 됩니다. 모든 스크립트가 상대경로로 참조하므로 스크립트 수정은 필요 없습니다.
