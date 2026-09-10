%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a9).
ptarc(p2,t0,a8).
ptarc(p3,t2,a6).
ptarc(p4,t3,a6).
ptarc(p5,t4,a6).
ptarcb(p5,t4,a6,a8).
ptarc(p6,t5,a6).
ptarc(p7,t6,a9).
ptarc(p8,t7,a1).
ptarc(p9,t8,a8).
tparc(t0,p9,a8).
tparc(t1,p7,a9).
tparc(t2,p4,a6).
tparc(t3,p5,a6).
tparc(t4,p6,a6).
tparcb(t4,p6,a6,a8).
tparc(t5,p2,a6).
tparc(t6,p3,a9).
tparc(t7,p1,a1).
tparc(t8,p8,a8).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p8,a1,0).
holdsbonds(p5,a6,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
