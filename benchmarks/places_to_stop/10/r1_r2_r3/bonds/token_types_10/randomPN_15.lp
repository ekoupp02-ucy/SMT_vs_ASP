%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a8).
ptarc(p2,t3,a8).
ptarc(p3,t6,a6).
ptarc(p4,t8,a8).
ptarc(p5,t2,a8).
ptarc(p6,t1,a7).
ptarcb(p6,t1,a5,a9).
ptarc(p7,t4,a2).
ptarc(p8,t7,a5).
ptarc(p9,t0,a4).
tparc(t0,p1,a4).
tparc(t1,p8,a7).
tparcb(t1,p8,a5,a9).
tparc(t2,p2,a8).
tparc(t3,p4,a8).
tparc(t4,p5,a2).
tparc(t5,p6,a8).
tparc(t6,p7,a6).
tparc(t7,p3,a5).
tparc(t8,p9,a8).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a3,0).
holds(p0,a8,0).
holds(p3,a6,0).
holds(p6,a7,0).
holds(p7,a2,0).
holds(p9,a4,0).
holdsbonds(p6,a5,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
