%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a3).
ptarc(p2,t6,a3).
ptarc(p2,t6,a4).
ptarc(p3,t3,a1).
ptarc(p4,t4,a4).
ptarc(p5,t2,a4).
ptarc(p6,t0,a3).
ptarcb(p7,t5,a3,a4).
ptarc(p8,t8,a3).
ptarc(p9,t7,a5).
tparc(t0,p8,a3).
tparc(t1,p4,a3).
tparc(t2,p4,a4).
tparc(t3,p2,a1).
tparc(t4,p3,a4).
tparcb(t5,p5,a3,a4).
tparc(t6,p6,a3).
tparc(t6,p7,a4).
tparc(t7,p1,a5).
tparc(t8,p9,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p3,a1,0).
holds(p9,a5,0).
holdsbonds(p7,a3,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
