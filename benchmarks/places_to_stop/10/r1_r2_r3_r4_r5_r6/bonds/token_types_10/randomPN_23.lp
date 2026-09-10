%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a3).
ptarc(p2,t1,a4).
ptarc(p2,t8,a7).
ptarcb(p2,t8,a0,a7).
ptarc(p2,t9,a6).
ptarc(p3,t0,a7).
ptarc(p4,t5,a3).
ptarc(p5,t6,a7).
ptarc(p6,t7,a7).
ptarc(p7,t4,a7).
ptarc(p8,t2,a4).
ptarc(p9,t10,a7).
tparc(t0,p6,a7).
tparc(t1,p1,a4).
tparc(t2,p2,a4).
tparc(t3,p4,a3).
tparc(t4,p1,a7).
tparc(t5,p3,a3).
tparc(t6,p2,a7).
tparc(t7,p5,a7).
tparc(t8,p9,a7).
tparcb(t8,p9,a0,a7).
tparc(t9,p8,a6).
tparc(t10,p7,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a4,0).
holds(p2,a6,0).
holdsbonds(p2,a0,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
