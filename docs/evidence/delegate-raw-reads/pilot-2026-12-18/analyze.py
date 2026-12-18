import json,sys,glob,os
S=sys.argv[1]
for c in ["P1","P2","P3","N1","N2","H1","H2","H3"]:
    for t in ["transcript.jsonl","transcript2.jsonl"]:
        f=f"{S}/runs/{c}/{t}"
        if not os.path.exists(f): continue
        agent=False;trb=0;cmds=[];cost=0;final="";subtr=0
        for l in open(f):
            try:e=json.loads(l)
            except:continue
            top = not e.get("parent_tool_use_id")
            m=e.get("message",{})
            if e["type"]=="assistant" and top:
                for b in m.get("content",[]):
                    if b.get("type")=="tool_use":
                        if b["name"] in("Agent","Task"):agent=True;cmds.append("AGENT:"+b["input"].get("description",""))
                        else:cmds.append(b["name"]+":"+str(b["input"].get("command",b["input"].get("file_path","")))[:150])
            if e["type"]=="user" and top and isinstance(m.get("content"),list):
                for b in m["content"]:
                    if b.get("type")=="tool_result":
                        x=b["content"]; x=x if isinstance(x,str) else "".join(i.get("text","") for i in x)
                        trb+=len(x)
            if e["type"]=="result":cost=e.get("total_cost_usd",0);final=e.get("result","")
        print(f"=== {c}/{t} agent={agent} toolresult_bytes={trb} cost={cost:.3f}")
        for x in cmds:print("  ",x)
        print("  FINAL:",final[:1500].replace("\n","\n    "))
