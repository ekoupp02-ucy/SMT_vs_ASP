%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a1).
ptarc(p2,t0,a6).
ptarc(p2,t0,a2).
ptarc(p2,t0,a7).
ptarc(p2,t0,a5).
ptarc(p2,t0,a8).
ptarc(p2,t2,a1).
ptarc(p2,t5,a1).
ptarc(p2,t6,a1).
ptarc(p5,t3,a5).
ptarc(p5,t3,a8).
ptarc(p5,t3,a4).
ptarc(p7,t7,a8).
ptarcb(p8,t4,a2,a9).
tparc(t0,p6,a2).
tparc(t0,p7,a8).
tparcb(t0,p4,a5,a7).
tparc(t0,p3,a6).
tparc(t1,p2,a1).
tparc(t2,p2,a1).
tparc(t3,p1,a5).
tparcb(t3,p9,a4,a8).
tparcb(t4,p5,a2,a9).
tparc(t5,p2,a1).
tparc(t6,p2,a1).
tparc(t7,p8,a8).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a3,0).
holds(p2,a5,0).
holds(p2,a6,0).
holds(p2,a7,0).
holds(p2,a8,0).
holds(p5,a4,0).
holdsbonds(p8,a2,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
