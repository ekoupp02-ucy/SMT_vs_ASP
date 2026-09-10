%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a3).
ptarc(p2,t0,a4).
ptarc(p3,t2,a6).
ptarc(p4,t3,a7).
ptarc(p5,t1,a7).
ptarc(p6,t5,a8).
ptarc(p7,t6,a6).
ptarc(p8,t7,a8).
ptarc(p9,t8,a9).
ptarcb(p9,t8,a4,a7).
tparc(t0,p9,a4).
tparc(t1,p4,a7).
tparc(t2,p7,a6).
tparc(t3,p3,a7).
tparc(t4,p5,a3).
tparc(t5,p8,a8).
tparc(t6,p6,a6).
tparc(t7,p2,a8).
tparc(t8,p1,a9).
tparcb(t8,p1,a4,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p3,a6,0).
holds(p6,a8,0).
holds(p9,a9,0).
holdsbonds(p9,a4,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
