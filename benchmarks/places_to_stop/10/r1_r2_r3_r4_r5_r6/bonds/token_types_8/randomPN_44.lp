%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a6).
ptarc(p0,t8,a2).
ptarc(p2,t3,a1).
ptarc(p3,t1,a1).
ptarc(p4,t2,a2).
ptarc(p5,t6,a2).
ptarc(p5,t6,a5).
ptarc(p5,t6,a3).
ptarc(p6,t5,a6).
ptarc(p7,t0,a5).
ptarc(p8,t7,a1).
ptarcb(p8,t7,a6,a7).
ptarc(p9,t0,a2).
tparc(t0,p4,a2).
tparc(t0,p1,a5).
tparc(t1,p2,a1).
tparc(t2,p3,a2).
tparc(t3,p2,a1).
tparc(t4,p6,a6).
tparc(t5,p5,a6).
tparc(t6,p9,a2).
tparcb(t6,p7,a3,a5).
tparc(t7,p6,a1).
tparcb(t7,p6,a6,a7).
tparc(t8,p8,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p2,a1,0).
holds(p5,a3,0).
holds(p5,a5,0).
holdsbonds(p8,a6,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
