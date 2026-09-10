%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a0).
ptarc(p3,t1,a9).
ptarc(p4,t6,a0).
ptarc(p5,t1,a2).
ptarc(p6,t3,a8).
ptarc(p7,t0,a9).
ptarc(p7,t0,a5).
ptarc(p7,t0,a8).
ptarcb(p7,t0,a0,a2).
ptarc(p8,t5,a2).
ptarc(p9,t4,a2).
tparcb(t0,p2,a0,a2).
tparc(t0,p3,a9).
tparc(t0,p3,a5).
tparc(t0,p6,a8).
tparc(t1,p1,a2).
tparc(t1,p1,a9).
tparc(t2,p4,a0).
tparc(t3,p5,a8).
tparc(t4,p8,a2).
tparc(t5,p7,a2).
tparc(t6,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p3,a9,0).
holds(p6,a8,0).
holds(p7,a5,0).
holdsbonds(p7,a0,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
