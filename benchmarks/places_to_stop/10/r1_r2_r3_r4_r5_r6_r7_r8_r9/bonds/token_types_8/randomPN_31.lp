%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t0,a0).
ptarc(p0,t0,a3).
ptarc(p0,t0,a1).
ptarc(p0,t4,a3).
ptarc(p3,t2,a2).
ptarc(p4,t3,a6).
ptarc(p4,t7,a0).
ptarc(p5,t1,a0).
ptarc(p5,t1,a7).
ptarc(p5,t1,a2).
ptarcb(p5,t5,a1,a2).
ptarc(p6,t6,a7).
ptarc(p7,t8,a3).
ptarc(p8,t9,a0).
ptarc(p9,t10,a2).
tparc(t0,p7,a3).
tparcb(t0,p8,a0,a1).
tparc(t1,p1,a2).
tparc(t1,p1,a0).
tparc(t1,p6,a7).
tparc(t2,p9,a2).
tparc(t3,p3,a6).
tparc(t4,p5,a3).
tparcb(t5,p1,a1,a2).
tparc(t6,p2,a7).
tparc(t7,p8,a0).
tparc(t8,p6,a3).
tparc(t9,p4,a0).
tparc(t10,p1,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p4,a6,0).
holds(p5,a7,0).
holdsbonds(p5,a1,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
