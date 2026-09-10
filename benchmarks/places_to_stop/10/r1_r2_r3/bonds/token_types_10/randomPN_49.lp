%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a2).
ptarc(p2,t5,a6).
ptarc(p3,t1,a3).
ptarcb(p3,t1,a6,a9).
ptarc(p4,t6,a3).
ptarc(p5,t0,a0).
ptarc(p6,t4,a5).
ptarc(p7,t8,a3).
ptarc(p8,t7,a3).
ptarc(p9,t3,a6).
tparc(t0,p1,a0).
tparc(t1,p4,a3).
tparcb(t1,p4,a6,a9).
tparc(t2,p3,a2).
tparc(t3,p2,a6).
tparc(t4,p5,a5).
tparc(t5,p6,a6).
tparc(t6,p8,a3).
tparc(t7,p7,a3).
tparc(t8,p9,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p3,a3,0).
holds(p5,a0,0).
holds(p6,a5,0).
holdsbonds(p3,a6,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
