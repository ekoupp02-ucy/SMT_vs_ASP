%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a3).
ptarc(p4,t0,a8).
ptarc(p4,t0,a4).
ptarc(p4,t0,a7).
ptarc(p4,t0,a3).
ptarc(p4,t0,a1).
ptarc(p4,t0,a5).
ptarc(p5,t1,a4).
ptarc(p6,t3,a1).
ptarcb(p6,t3,a1,a5).
ptarc(p7,t4,a7).
ptarc(p8,t5,a9).
ptarc(p9,t6,a3).
tparc(t0,p3,a4).
tparc(t0,p3,a8).
tparc(t0,p6,a7).
tparc(t0,p6,a1).
tparc(t0,p9,a5).
tparc(t0,p9,a3).
tparc(t1,p4,a4).
tparc(t2,p5,a3).
tparc(t3,p2,a1).
tparcb(t3,p2,a1,a5).
tparc(t4,p1,a7).
tparc(t5,p7,a9).
tparc(t6,p8,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a6,0).
holds(p4,a4,0).
holds(p4,a7,0).
holds(p4,a8,0).
holds(p8,a9,0).
holdsbonds(p6,a1,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
