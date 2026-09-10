%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a3).
ptarc(p2,t1,a8).
ptarc(p3,t2,a1).
ptarc(p4,t2,a7).
ptarc(p5,t0,a7).
ptarc(p5,t0,a6).
ptarcb(p5,t0,a1,a3).
ptarc(p6,t3,a3).
ptarc(p7,t5,a1).
ptarc(p8,t6,a3).
ptarc(p9,t7,a6).
tparcb(t0,p9,a6,a7).
tparcb(t0,p8,a1,a3).
tparc(t1,p8,a8).
tparc(t2,p7,a1).
tparc(t2,p7,a7).
tparc(t3,p5,a3).
tparc(t4,p6,a3).
tparc(t5,p1,a1).
tparc(t6,p2,a3).
tparc(t7,p4,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a9,0).
holds(p2,a8,0).
holds(p4,a7,0).
holds(p5,a6,0).
holdsbonds(p5,a1,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
