%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a5).
ptarc(p3,t0,a1).
ptarc(p3,t0,a5).
ptarc(p3,t0,a0).
ptarcb(p3,t0,a3,a7).
ptarc(p3,t2,a4).
ptarc(p4,t3,a5).
ptarc(p5,t7,a1).
ptarc(p5,t8,a7).
ptarc(p6,t5,a5).
ptarc(p7,t6,a9).
ptarc(p8,t4,a9).
tparc(t0,p1,a0).
tparcb(t0,p1,a3,a7).
tparc(t0,p5,a1).
tparc(t0,p9,a5).
tparc(t1,p4,a5).
tparc(t2,p4,a4).
tparc(t3,p6,a5).
tparc(t4,p7,a9).
tparc(t5,p3,a5).
tparc(t6,p2,a9).
tparc(t7,p7,a1).
tparc(t8,p8,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p3,a0,0).
holds(p3,a1,0).
holds(p3,a4,0).
holds(p7,a9,0).
holdsbonds(p3,a3,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
