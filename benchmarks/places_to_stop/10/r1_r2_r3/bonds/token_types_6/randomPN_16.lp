%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a5).
ptarc(p2,t0,a3).
ptarc(p3,t2,a1).
ptarc(p4,t1,a4).
ptarc(p5,t4,a5).
ptarc(p6,t5,a1).
ptarc(p7,t3,a3).
ptarcb(p7,t3,a0,a3).
ptarc(p8,t7,a4).
ptarc(p9,t8,a3).
tparc(t0,p1,a3).
tparc(t1,p8,a4).
tparc(t2,p6,a1).
tparc(t3,p9,a3).
tparcb(t3,p9,a0,a3).
tparc(t4,p4,a5).
tparc(t5,p2,a1).
tparc(t6,p7,a5).
tparc(t7,p3,a4).
tparc(t8,p5,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a5,0).
holds(p3,a1,0).
holds(p4,a4,0).
holdsbonds(p7,a0,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
