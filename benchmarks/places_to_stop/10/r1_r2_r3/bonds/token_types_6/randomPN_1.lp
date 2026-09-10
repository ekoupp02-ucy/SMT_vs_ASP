%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a2).
ptarc(p2,t1,a0).
ptarc(p3,t2,a3).
ptarc(p4,t3,a3).
ptarc(p5,t0,a3).
ptarc(p6,t5,a3).
ptarcb(p6,t5,a2,a5).
ptarc(p7,t6,a5).
ptarc(p8,t7,a2).
ptarc(p9,t8,a3).
tparc(t0,p9,a3).
tparc(t1,p1,a0).
tparc(t2,p4,a3).
tparc(t3,p2,a3).
tparc(t4,p8,a2).
tparc(t5,p7,a3).
tparcb(t5,p7,a2,a5).
tparc(t6,p3,a5).
tparc(t7,p5,a2).
tparc(t8,p6,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a4,0).
holds(p2,a0,0).
holds(p3,a3,0).
holdsbonds(p6,a2,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
