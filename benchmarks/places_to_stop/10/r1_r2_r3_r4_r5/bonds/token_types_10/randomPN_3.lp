%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a1).
ptarc(p2,t0,a0).
ptarc(p3,t4,a6).
ptarc(p4,t9,a0).
ptarc(p5,t2,a7).
ptarcb(p5,t2,a1,a6).
ptarc(p5,t6,a6).
ptarc(p6,t8,a1).
ptarc(p7,t7,a2).
ptarc(p8,t5,a2).
ptarc(p9,t3,a1).
tparc(t0,p4,a0).
tparc(t1,p2,a1).
tparc(t2,p1,a7).
tparcb(t2,p1,a1,a6).
tparc(t3,p6,a1).
tparc(t4,p5,a6).
tparc(t5,p7,a2).
tparc(t6,p1,a6).
tparc(t7,p3,a2).
tparc(t8,p8,a1).
tparc(t9,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a0,0).
holds(p5,a7,0).
holds(p7,a2,0).
holdsbonds(p5,a1,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
