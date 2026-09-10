%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t7,a2).
ptarcb(p0,t7,a1,a5).
ptarc(p2,t4,a3).
ptarc(p3,t1,a1).
ptarc(p4,t3,a5).
ptarc(p5,t0,a1).
ptarc(p6,t5,a3).
ptarc(p7,t6,a1).
ptarc(p8,t2,a5).
ptarc(p9,t8,a3).
tparc(t0,p1,a1).
tparc(t1,p7,a1).
tparc(t2,p4,a5).
tparc(t3,p3,a5).
tparc(t4,p9,a3).
tparc(t5,p2,a3).
tparc(t6,p6,a1).
tparc(t7,p8,a2).
tparcb(t7,p8,a1,a5).
tparc(t8,p5,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p2,a3,0).
holdsbonds(p0,a1,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
