% L4b: build chain a-b-c (t1 then t2), then OC-reverse t1.
% Expected: a freed (orphan), b-c bond stays intact.
ptarc(p1,t1,a).
ptarc(p1,t1,b).
tparcb(t1,p1,a,b).
ptarc(p1,t2,b).
ptarc(p1,t2,c).
tparcb(t2,p1,b,c).
holds(p1,a,0).
holds(p1,b,0).
holds(p1,c,0).
time(0..3).
history(0..3).
