%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a8).
ptarc(p2,t4,a6).
ptarc(p3,t2,a4).
ptarcb(p3,t2,a6,a8).
ptarc(p4,t3,a8).
ptarc(p5,t0,a1).
ptarc(p6,t5,a6).
ptarc(p7,t6,a6).
ptarc(p8,t7,a1).
ptarc(p9,t8,a6).
tparc(t0,p8,a1).
tparc(t1,p4,a8).
tparc(t2,p7,a4).
tparcb(t2,p7,a6,a8).
tparc(t3,p3,a8).
tparc(t4,p5,a6).
tparc(t5,p2,a6).
tparc(t6,p9,a6).
tparc(t7,p1,a1).
tparc(t8,p6,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p3,a4,0).
holds(p5,a1,0).
holdsbonds(p3,a6,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
