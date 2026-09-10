%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a5).
ptarc(p2,t1,a2).
ptarc(p3,t3,a2).
ptarc(p4,t0,a7).
ptarc(p5,t4,a5).
ptarcb(p5,t4,a0,a5).
ptarc(p6,t5,a5).
ptarc(p7,t6,a4).
ptarc(p8,t7,a7).
ptarc(p9,t8,a2).
tparc(t0,p8,a7).
tparc(t1,p1,a2).
tparc(t2,p5,a5).
tparc(t3,p9,a2).
tparc(t4,p6,a5).
tparcb(t4,p6,a0,a5).
tparc(t5,p3,a5).
tparc(t6,p4,a4).
tparc(t7,p2,a7).
tparc(t8,p7,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a3,0).
holds(p0,a6,0).
holds(p2,a2,0).
holds(p4,a7,0).
holds(p7,a4,0).
holdsbonds(p5,a0,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
