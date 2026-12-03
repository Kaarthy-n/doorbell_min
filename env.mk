# Tool, PDK and frame paths: the only machine-specific file. Override on the command line: make OR=/path/openroad
PDK_ROOT  ?= $(HOME)/PDKs
PDK       ?= scl_cp8d
REF       ?= $(HOME)/Projects/ref_scl_cp8d/examples/apb-scl-0.8u
FRAME_GDS ?= $(HOME)/Projects/frame_work/Padframe_database/pad_frame_gds/frame3mmx3mm.gds
OR        ?= $(HOME)/Crucible/tools/openroad/26Q3-771-g7cfb2105c9/tool_bin/openroad
YOSYS     ?= $(HOME)/Crucible/tools/yosys/0.63.0/tool_bin/yosys
KLAYOUT   ?= klayout
IVERILOG  ?= iverilog
VVP       ?= vvp
export PDK_ROOT PDK REF FRAME_GDS OR YOSYS KLAYOUT IVERILOG VVP
