%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a7).
ptarc(p2,t3,a2).
ptarc(p3,t5,a5).
ptarc(p4,t0,a9).
ptarc(p5,t4,a3).
ptarc(p6,t2,a3).
ptarc(p7,t6,a5).
ptarc(p8,t7,a6).
ptarcb(p8,t7,a7,a9).
ptarc(p9,t8,a2).
tparc(t0,p1,a9).
tparc(t1,p8,a7).
tparc(t2,p5,a3).
tparc(t3,p9,a2).
tparc(t4,p2,a3).
tparc(t5,p7,a5).
tparc(t6,p6,a5).
tparc(t7,p3,a6).
tparcb(t7,p3,a7,a9).
tparc(t8,p4,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a4,0).
holds(p0,a8,0).
holds(p2,a2,0).
holds(p3,a5,0).
holds(p5,a3,0).
holds(p8,a6,0).
holdsbonds(p8,a7,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
