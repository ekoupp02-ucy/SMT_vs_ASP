%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a6).
ptarc(p0,t7,a2).
ptarc(p3,t4,a8).
ptarc(p4,t0,a9).
ptarc(p4,t0,a8).
ptarc(p5,t2,a5).
ptarc(p6,t1,a0).
ptarc(p7,t6,a0).
ptarcb(p7,t6,a5,a9).
ptarc(p8,t5,a3).
ptarc(p9,t8,a6).
tparc(t0,p1,a9).
tparc(t0,p2,a8).
tparc(t1,p7,a0).
tparc(t2,p4,a5).
tparc(t3,p9,a6).
tparc(t4,p5,a8).
tparc(t5,p6,a3).
tparc(t6,p3,a0).
tparcb(t6,p3,a5,a9).
tparc(t7,p8,a2).
tparc(t8,p7,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p3,a8,0).
holds(p6,a0,0).
holds(p8,a3,0).
holdsbonds(p7,a5,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
