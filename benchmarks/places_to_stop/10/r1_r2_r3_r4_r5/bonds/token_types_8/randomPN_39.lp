%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a1).
ptarc(p2,t1,a2).
ptarcb(p2,t1,a3,a7).
ptarc(p3,t7,a1).
ptarc(p4,t6,a3).
ptarc(p5,t4,a0).
ptarc(p6,t3,a6).
ptarc(p7,t0,a1).
ptarc(p8,t2,a0).
ptarc(p9,t8,a6).
tparc(t0,p3,a1).
tparc(t1,p1,a2).
tparcb(t1,p1,a3,a7).
tparc(t2,p5,a0).
tparc(t3,p9,a6).
tparc(t4,p2,a0).
tparc(t5,p6,a1).
tparc(t6,p7,a3).
tparc(t7,p8,a1).
tparc(t8,p4,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p2,a2,0).
holds(p5,a0,0).
holds(p6,a6,0).
holdsbonds(p2,a3,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
