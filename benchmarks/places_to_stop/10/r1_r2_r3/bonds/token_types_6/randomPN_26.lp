%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a4).
ptarc(p2,t0,a0).
ptarc(p3,t2,a1).
ptarc(p4,t7,a3).
ptarc(p5,t4,a1).
ptarcb(p5,t4,a4,a5).
ptarc(p6,t5,a0).
ptarc(p7,t1,a3).
ptarc(p8,t3,a5).
ptarc(p9,t8,a4).
tparc(t0,p6,a0).
tparc(t1,p4,a3).
tparc(t2,p2,a1).
tparc(t3,p3,a5).
tparc(t4,p1,a1).
tparcb(t4,p1,a4,a5).
tparc(t5,p5,a0).
tparc(t6,p9,a4).
tparc(t7,p8,a3).
tparc(t8,p7,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p2,a0,0).
holds(p3,a1,0).
holds(p4,a3,0).
holdsbonds(p5,a4,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
