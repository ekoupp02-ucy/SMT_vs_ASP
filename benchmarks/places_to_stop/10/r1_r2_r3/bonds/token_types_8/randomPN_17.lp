%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a2).
ptarc(p2,t4,a2).
ptarc(p3,t2,a2).
ptarcb(p3,t2,a2,a4).
ptarc(p4,t7,a5).
ptarc(p5,t1,a4).
ptarc(p6,t6,a2).
ptarc(p7,t3,a5).
ptarc(p8,t0,a2).
ptarc(p9,t8,a5).
tparc(t0,p3,a2).
tparc(t1,p1,a4).
tparc(t2,p2,a2).
tparcb(t2,p2,a2,a4).
tparc(t3,p4,a5).
tparc(t4,p5,a2).
tparc(t5,p6,a2).
tparc(t6,p7,a2).
tparc(t7,p9,a5).
tparc(t8,p8,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a3,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p4,a5,0).
holdsbonds(p3,a2,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
