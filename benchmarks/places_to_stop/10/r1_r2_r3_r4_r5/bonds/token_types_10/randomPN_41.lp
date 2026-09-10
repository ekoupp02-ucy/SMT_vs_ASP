%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a4).
ptarc(p0,t6,a4).
ptarc(p2,t9,a4).
ptarc(p3,t0,a0).
ptarc(p4,t8,a0).
ptarc(p5,t5,a0).
ptarc(p6,t3,a3).
ptarc(p7,t7,a6).
ptarcb(p7,t7,a3,a5).
ptarc(p8,t4,a7).
ptarc(p9,t1,a8).
tparc(t0,p5,a0).
tparc(t1,p1,a8).
tparc(t2,p2,a4).
tparc(t3,p7,a3).
tparc(t4,p1,a7).
tparc(t5,p4,a0).
tparc(t6,p6,a4).
tparc(t7,p3,a6).
tparcb(t7,p3,a3,a5).
tparc(t8,p8,a0).
tparc(t9,p9,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a9,0).
holds(p3,a0,0).
holds(p7,a6,0).
holds(p8,a7,0).
holds(p9,a8,0).
holdsbonds(p7,a3,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
