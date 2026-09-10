%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a5).
ptarc(p0,t2,a6).
ptarc(p0,t7,a1).
ptarc(p2,t3,a2).
ptarc(p3,t5,a2).
ptarc(p4,t8,a1).
ptarc(p5,t0,a4).
ptarcb(p6,t6,a6,a7).
ptarc(p7,t4,a5).
ptarc(p8,t9,a5).
ptarc(p8,t9,a7).
ptarc(p8,t9,a0).
ptarc(p8,t9,a4).
tparc(t0,p8,a4).
tparc(t1,p6,a5).
tparc(t2,p4,a6).
tparc(t3,p3,a2).
tparc(t4,p2,a5).
tparc(t5,p5,a2).
tparcb(t6,p9,a6,a7).
tparc(t7,p4,a1).
tparc(t8,p7,a1).
tparc(t9,p1,a5).
tparc(t9,p1,a7).
tparc(t9,p9,a4).
tparc(t9,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p2,a2,0).
holds(p5,a4,0).
holds(p8,a0,0).
holdsbonds(p6,a6,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
