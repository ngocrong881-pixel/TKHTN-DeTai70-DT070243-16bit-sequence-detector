# 2026-12-22T01:10:54.326898500
import vitis

client = vitis.create_client()
client.set_workspace(path="C:/Users/FPT/Documents/Vitis/TKHTN_De70")

platform = client.create_platform_component(name = "TKHTN_De70",hw_design = "C:/Users/FPT/Documents/VIVADO/TKHTN/TKHTN_De70/design_de_70_wrapper.xsa",os = "standalone",cpu = "microblaze_0",domain_name = "standalone_microblaze_0")

platform = client.get_component(name="TKHTN_De70")
status = platform.build()

comp = client.create_app_component(name="De70_TKHTN",platform = "C:/Users/FPT/Documents/Vitis/TKHTN_De70/TKHTN_De70/export/TKHTN_De70/TKHTN_De70.xpfm",domain = "standalone_microblaze_0")

status = platform.build()

comp = client.get_component(name="De70_TKHTN")
comp.build()

vitis.dispose()

