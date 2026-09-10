%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a5).
ptarc(p2,t0,a7).
ptarc(p2,t2,a0).
ptarc(p2,t5,a7).
ptarc(p2,t10,a5).
ptarcb(p3,t3,a2,a7).
ptarc(p4,t4,a9).
ptarc(p5,t7,a5).
ptarc(p6,t8,a5).
ptarc(p7,t1,a9).
ptarc(p8,t9,a7).
ptarc(p9,t11,a0).
tparc(t0,p1,a7).
tparc(t1,p4,a9).
tparc(t2,p9,a0).
tparcb(t3,p2,a2,a7).
tparc(t4,p3,a9).
tparc(t5,p8,a7).
tparc(t6,p5,a5).
tparc(t7,p6,a5).
tparc(t8,p7,a5).
tparc(t9,p1,a7).
tparc(t10,p1,a5).
tparc(t11,p2,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p2,a0,0).
holds(p4,a9,0).
holdsbonds(p3,a2,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
