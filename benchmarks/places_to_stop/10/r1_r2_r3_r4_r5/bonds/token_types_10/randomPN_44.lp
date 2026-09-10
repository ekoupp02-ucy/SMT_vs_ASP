%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a7).
ptarc(p4,t3,a8).
ptarc(p5,t2,a6).
ptarc(p6,t0,a6).
ptarc(p6,t0,a8).
ptarc(p6,t0,a1).
ptarcb(p6,t0,a3,a7).
ptarc(p7,t4,a8).
ptarc(p8,t5,a7).
ptarc(p8,t6,a3).
ptarc(p9,t7,a3).
tparcb(t0,p9,a3,a7).
tparcb(t0,p9,a3,a8).
tparc(t0,p3,a1).
tparc(t0,p5,a6).
tparc(t1,p8,a7).
tparc(t2,p2,a6).
tparc(t3,p6,a8).
tparc(t4,p1,a8).
tparc(t5,p4,a7).
tparc(t6,p4,a3).
tparc(t7,p7,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a9,0).
holds(p4,a8,0).
holds(p5,a6,0).
holds(p6,a1,0).
holdsbonds(p6,a3,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
