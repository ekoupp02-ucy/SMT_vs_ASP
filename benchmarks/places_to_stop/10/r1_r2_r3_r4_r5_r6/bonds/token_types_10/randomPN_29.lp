%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a0).
ptarc(p3,t1,a4).
ptarc(p4,t2,a1).
ptarc(p5,t2,a8).
ptarc(p6,t0,a3).
ptarc(p6,t0,a4).
ptarcb(p6,t0,a1,a8).
ptarc(p7,t5,a0).
ptarc(p8,t3,a8).
tparc(t0,p3,a4).
tparc(t0,p5,a3).
tparcb(t0,p4,a1,a8).
tparc(t1,p2,a4).
tparc(t2,p1,a1).
tparc(t2,p9,a8).
tparc(t3,p6,a8).
tparc(t4,p7,a0).
tparc(t5,p8,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p3,a4,0).
holds(p6,a3,0).
holdsbonds(p6,a1,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
