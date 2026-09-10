%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a6).
ptarc(p2,t4,a5).
ptarc(p3,t1,a5).
ptarc(p5,t3,a3).
ptarc(p6,t5,a5).
ptarc(p7,t0,a2).
ptarcb(p7,t0,a4,a5).
ptarc(p7,t7,a1).
ptarc(p7,t7,a7).
ptarc(p7,t7,a3).
ptarc(p8,t6,a4).
ptarc(p9,t8,a3).
tparc(t0,p5,a2).
tparcb(t0,p5,a4,a5).
tparc(t1,p2,a5).
tparc(t2,p3,a6).
tparc(t3,p9,a3).
tparc(t4,p6,a5).
tparc(t5,p7,a5).
tparc(t6,p1,a4).
tparc(t7,p5,a3).
tparc(t7,p8,a1).
tparc(t7,p8,a7).
tparc(t8,p4,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a6,0).
holds(p5,a3,0).
holds(p7,a1,0).
holds(p7,a2,0).
holds(p7,a7,0).
holdsbonds(p7,a4,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
