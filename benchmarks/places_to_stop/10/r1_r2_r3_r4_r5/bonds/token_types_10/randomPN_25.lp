%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarcb(p0,t3,a1,a4).
ptarc(p2,t4,a1).
ptarc(p3,t2,a1).
ptarc(p5,t1,a4).
ptarc(p6,t1,a1).
ptarc(p7,t0,a6).
ptarc(p7,t0,a2).
ptarc(p7,t0,a0).
ptarc(p8,t5,a8).
ptarc(p9,t6,a0).
tparc(t0,p4,a6).
tparc(t0,p4,a2).
tparc(t0,p9,a0).
tparcb(t1,p3,a1,a4).
tparc(t2,p2,a1).
tparcb(t3,p6,a1,a4).
tparc(t4,p7,a1).
tparc(t5,p1,a8).
tparc(t6,p8,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p7,a0,0).
holds(p7,a2,0).
holds(p7,a6,0).
holds(p8,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
