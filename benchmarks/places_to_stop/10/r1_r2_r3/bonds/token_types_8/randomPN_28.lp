%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a2).
ptarc(p2,t4,a2).
ptarc(p3,t0,a2).
ptarc(p4,t3,a1).
ptarc(p5,t2,a1).
ptarc(p6,t7,a2).
ptarc(p7,t6,a6).
ptarcb(p7,t6,a1,a2).
ptarc(p8,t5,a0).
ptarc(p9,t8,a1).
tparc(t0,p6,a2).
tparc(t1,p2,a2).
tparc(t2,p3,a1).
tparc(t3,p9,a1).
tparc(t4,p7,a2).
tparc(t5,p4,a0).
tparc(t6,p5,a6).
tparcb(t6,p5,a1,a2).
tparc(t7,p8,a2).
tparc(t8,p1,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p7,a6,0).
holds(p8,a0,0).
holdsbonds(p7,a1,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
