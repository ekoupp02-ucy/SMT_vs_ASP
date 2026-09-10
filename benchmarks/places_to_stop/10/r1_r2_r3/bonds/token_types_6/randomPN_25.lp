%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a5).
ptarc(p2,t1,a4).
ptarc(p3,t2,a4).
ptarc(p4,t8,a0).
ptarcb(p4,t8,a2,a3).
ptarc(p5,t0,a2).
ptarc(p6,t5,a0).
ptarc(p7,t4,a0).
ptarc(p8,t7,a2).
ptarc(p9,t3,a5).
tparc(t0,p8,a2).
tparc(t1,p3,a4).
tparc(t2,p1,a4).
tparc(t3,p2,a5).
tparc(t4,p6,a0).
tparc(t5,p5,a0).
tparc(t6,p7,a5).
tparc(t7,p4,a2).
tparc(t8,p9,a0).
tparcb(t8,p9,a2,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a5,0).
holds(p2,a4,0).
holds(p4,a0,0).
holdsbonds(p4,a2,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
