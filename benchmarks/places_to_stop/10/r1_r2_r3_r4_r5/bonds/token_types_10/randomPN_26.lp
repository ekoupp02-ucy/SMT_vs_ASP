%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a2).
ptarc(p2,t0,a9).
ptarc(p3,t2,a6).
ptarc(p4,t5,a2).
ptarc(p5,t4,a1).
ptarcb(p5,t4,a3,a6).
ptarc(p6,t1,a4).
ptarc(p7,t6,a6).
ptarc(p8,t7,a4).
ptarc(p9,t8,a4).
tparc(t0,p1,a9).
tparc(t1,p8,a4).
tparc(t2,p5,a6).
tparc(t3,p4,a2).
tparc(t4,p7,a1).
tparcb(t4,p7,a3,a6).
tparc(t5,p6,a2).
tparc(t6,p2,a6).
tparc(t7,p9,a4).
tparc(t8,p3,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p2,a9,0).
holds(p5,a1,0).
holds(p6,a4,0).
holdsbonds(p5,a3,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
