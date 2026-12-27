# 2026-12-22T22:16:39.576104200
import vitis

client = vitis.create_client()
client.set_workspace(path="C:/Users/FPT/Documents/Vitis/TKHTN_De70")

platform = client.get_component(name="TKHTN_De70")
status = platform.build()

comp = client.get_component(name="De70_TKHTN")
comp.build()

status = platform.build()

comp.build()

vitis.dispose()

vitis.dispose()

