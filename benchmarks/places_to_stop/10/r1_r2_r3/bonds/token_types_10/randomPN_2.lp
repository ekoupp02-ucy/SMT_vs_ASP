%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a6).
ptarc(p2,t6,a4).
ptarc(p3,t2,a6).
ptarc(p4,t4,a2).
ptarcb(p4,t4,a8,a9).
ptarc(p5,t3,a9).
ptarc(p6,t8,a6).
ptarc(p7,t0,a9).
ptarc(p8,t7,a9).
ptarc(p9,t5,a4).
tparc(t0,p8,a9).
tparc(t1,p3,a6).
tparc(t2,p6,a6).
tparc(t3,p1,a9).
tparc(t4,p5,a2).
tparcb(t4,p5,a8,a9).
tparc(t5,p2,a4).
tparc(t6,p7,a4).
tparc(t7,p4,a9).
tparc(t8,p9,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p2,a4,0).
holds(p4,a2,0).
holdsbonds(p4,a8,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
