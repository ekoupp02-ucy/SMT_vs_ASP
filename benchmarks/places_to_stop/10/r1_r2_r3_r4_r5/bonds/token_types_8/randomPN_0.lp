%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a7).
ptarc(p2,t0,a2).
ptarc(p3,t6,a7).
ptarc(p3,t8,a7).
ptarc(p4,t3,a3).
ptarc(p5,t4,a7).
ptarc(p6,t5,a2).
ptarc(p7,t9,a7).
ptarc(p8,t7,a2).
ptarcb(p8,t7,a1,a2).
ptarc(p9,t1,a2).
tparc(t0,p8,a2).
tparc(t1,p6,a2).
tparc(t2,p3,a7).
tparc(t3,p2,a3).
tparc(t4,p1,a7).
tparc(t5,p4,a2).
tparc(t6,p7,a7).
tparc(t7,p5,a2).
tparcb(t7,p5,a1,a2).
tparc(t8,p7,a7).
tparc(t9,p9,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p4,a3,0).
holdsbonds(p8,a1,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
