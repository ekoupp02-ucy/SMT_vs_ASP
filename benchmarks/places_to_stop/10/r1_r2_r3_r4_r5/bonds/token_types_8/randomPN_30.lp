%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a3).
ptarc(p0,t5,a0).
ptarc(p2,t0,a6).
ptarc(p2,t3,a0).
ptarc(p2,t10,a0).
ptarc(p3,t7,a7).
ptarc(p4,t2,a5).
ptarc(p5,t6,a5).
ptarc(p6,t9,a7).
ptarc(p7,t8,a3).
ptarcb(p7,t8,a0,a6).
ptarc(p8,t4,a2).
ptarc(p9,t11,a5).
tparc(t0,p7,a6).
tparc(t1,p5,a3).
tparc(t2,p5,a5).
tparc(t3,p1,a0).
tparc(t4,p1,a2).
tparc(t5,p4,a0).
tparc(t6,p9,a5).
tparc(t7,p6,a7).
tparc(t8,p3,a3).
tparcb(t8,p3,a0,a6).
tparc(t9,p8,a7).
tparc(t10,p1,a0).
tparc(t11,p2,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p3,a7,0).
holds(p4,a5,0).
holds(p8,a2,0).
holdsbonds(p7,a0,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
