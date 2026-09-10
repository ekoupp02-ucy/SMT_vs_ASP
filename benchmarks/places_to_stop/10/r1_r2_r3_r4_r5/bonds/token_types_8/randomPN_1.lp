%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a0).
ptarc(p0,t5,a5).
ptarc(p0,t6,a2).
ptarc(p3,t8,a2).
ptarc(p4,t0,a1).
ptarcb(p4,t0,a2,a4).
ptarc(p5,t3,a0).
ptarc(p5,t11,a2).
ptarc(p6,t4,a2).
ptarc(p7,t7,a2).
ptarc(p8,t1,a6).
ptarc(p8,t9,a2).
ptarc(p9,t10,a1).
tparcb(t0,p3,a2,a4).
tparc(t0,p1,a1).
tparc(t1,p2,a6).
tparc(t2,p5,a0).
tparc(t3,p4,a0).
tparc(t4,p5,a2).
tparc(t5,p6,a5).
tparc(t6,p7,a2).
tparc(t7,p6,a2).
tparc(t8,p8,a2).
tparc(t9,p2,a2).
tparc(t10,p4,a1).
tparc(t11,p9,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p4,a1,0).
holds(p8,a6,0).
holdsbonds(p4,a2,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
