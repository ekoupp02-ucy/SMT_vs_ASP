%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a8).
ptarc(p2,t3,a4).
ptarc(p2,t5,a0).
ptarc(p3,t0,a5).
ptarc(p4,t4,a4).
ptarc(p5,t2,a6).
ptarc(p6,t6,a0).
ptarcb(p6,t6,a7,a9).
ptarc(p7,t7,a5).
ptarc(p9,t8,a6).
tparc(t0,p7,a5).
tparc(t1,p4,a8).
tparc(t2,p9,a6).
tparc(t3,p4,a4).
tparc(t4,p2,a4).
tparc(t5,p5,a0).
tparc(t6,p1,a0).
tparcb(t6,p1,a7,a9).
tparc(t7,p6,a5).
tparc(t8,p3,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a8,0).
holds(p2,a0,0).
holds(p2,a4,0).
holds(p3,a5,0).
holds(p5,a6,0).
holdsbonds(p6,a7,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
