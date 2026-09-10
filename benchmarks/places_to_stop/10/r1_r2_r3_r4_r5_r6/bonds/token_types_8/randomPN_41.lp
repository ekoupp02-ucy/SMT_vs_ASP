%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a4).
ptarc(p2,t0,a6).
ptarc(p2,t8,a3).
ptarc(p3,t1,a5).
ptarc(p4,t5,a5).
ptarc(p5,t6,a6).
ptarc(p5,t7,a3).
ptarcb(p5,t7,a2,a5).
ptarc(p6,t3,a3).
ptarc(p8,t4,a1).
ptarc(p8,t4,a4).
ptarc(p8,t4,a2).
ptarc(p8,t4,a3).
ptarc(p8,t4,a0).
ptarc(p8,t4,a6).
tparc(t0,p5,a6).
tparc(t1,p4,a5).
tparc(t2,p3,a4).
tparc(t3,p2,a3).
tparcb(t4,p7,a4,a6).
tparc(t4,p1,a0).
tparc(t4,p1,a1).
tparc(t4,p9,a2).
tparc(t4,p9,a3).
tparc(t5,p6,a5).
tparc(t6,p8,a6).
tparc(t7,p5,a3).
tparcb(t7,p5,a2,a5).
tparc(t8,p2,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a4,0).
holds(p0,a7,0).
holds(p2,a3,0).
holds(p2,a6,0).
holds(p8,a0,0).
holds(p8,a1,0).
holdsbonds(p5,a2,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
