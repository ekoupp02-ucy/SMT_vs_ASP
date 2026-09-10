%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t8,a3).
ptarc(p2,t1,a6).
ptarc(p3,t6,a7).
ptarc(p4,t5,a5).
ptarc(p5,t4,a7).
ptarc(p6,t0,a7).
ptarc(p7,t2,a7).
ptarc(p8,t7,a2).
ptarcb(p8,t7,a4,a9).
ptarc(p9,t3,a2).
tparc(t0,p5,a7).
tparc(t1,p1,a6).
tparc(t2,p2,a7).
tparc(t3,p8,a2).
tparc(t4,p3,a7).
tparc(t5,p6,a5).
tparc(t6,p7,a7).
tparc(t7,p4,a2).
tparcb(t7,p4,a4,a9).
tparc(t8,p9,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a3,0).
holds(p0,a8,0).
holds(p2,a6,0).
holds(p3,a7,0).
holds(p4,a5,0).
holds(p8,a2,0).
holdsbonds(p8,a4,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
