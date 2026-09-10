%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a2).
ptarc(p2,t4,a1).
ptarc(p2,t7,a1).
ptarc(p3,t3,a7).
ptarc(p3,t9,a7).
ptarc(p3,t10,a6).
ptarc(p4,t5,a4).
ptarc(p5,t6,a4).
ptarc(p6,t1,a7).
ptarc(p6,t1,a6).
ptarc(p7,t8,a4).
ptarc(p8,t0,a1).
ptarcb(p8,t0,a1,a2).
ptarc(p9,t11,a2).
tparc(t0,p2,a1).
tparcb(t0,p2,a1,a2).
tparc(t1,p5,a6).
tparc(t1,p1,a7).
tparc(t2,p9,a2).
tparc(t3,p2,a7).
tparc(t4,p2,a1).
tparc(t5,p5,a4).
tparc(t6,p7,a4).
tparc(t7,p6,a1).
tparc(t8,p4,a4).
tparc(t9,p6,a7).
tparc(t10,p8,a6).
tparc(t11,p3,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p3,a6,0).
holds(p3,a7,0).
holds(p4,a4,0).
holdsbonds(p8,a1,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
