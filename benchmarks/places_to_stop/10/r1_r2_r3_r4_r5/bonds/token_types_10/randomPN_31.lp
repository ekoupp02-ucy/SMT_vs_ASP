%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a0).
ptarc(p2,t0,a2).
ptarc(p2,t0,a7).
ptarc(p2,t0,a1).
ptarcb(p2,t0,a3,a9).
ptarc(p3,t5,a2).
ptarc(p4,t3,a2).
ptarc(p7,t4,a1).
ptarc(p8,t2,a2).
ptarc(p9,t1,a2).
tparcb(t0,p5,a3,a9).
tparcb(t0,p7,a1,a2).
tparc(t0,p1,a7).
tparc(t1,p3,a2).
tparc(t2,p4,a2).
tparc(t3,p2,a2).
tparc(t4,p6,a1).
tparc(t5,p8,a2).
tparc(t6,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p2,a1,0).
holds(p2,a2,0).
holds(p2,a7,0).
holdsbonds(p2,a3,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
