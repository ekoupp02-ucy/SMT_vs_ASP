%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a5).
ptarc(p2,t0,a1).
ptarc(p3,t4,a5).
ptarc(p4,t3,a1).
ptarc(p5,t2,a2).
ptarc(p6,t5,a4).
ptarc(p7,t6,a4).
ptarc(p8,t7,a1).
ptarc(p9,t8,a3).
ptarcb(p9,t8,a1,a6).
tparc(t0,p4,a1).
tparc(t1,p2,a5).
tparc(t2,p1,a2).
tparc(t3,p8,a1).
tparc(t4,p5,a5).
tparc(t5,p7,a4).
tparc(t6,p3,a4).
tparc(t7,p9,a1).
tparc(t8,p6,a3).
tparcb(t8,p6,a1,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p5,a2,0).
holds(p6,a4,0).
holds(p9,a3,0).
holdsbonds(p9,a1,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
