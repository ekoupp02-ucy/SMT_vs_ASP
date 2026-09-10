%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a1).
ptarcb(p3,t0,a1,a3).
ptarc(p4,t2,a1).
ptarc(p5,t3,a2).
ptarc(p6,t4,a2).
ptarc(p7,t5,a3).
ptarc(p8,t1,a2).
ptarc(p8,t1,a3).
ptarc(p8,t1,a1).
ptarc(p9,t7,a3).
tparcb(t0,p7,a1,a3).
tparcb(t1,p6,a2,a3).
tparc(t1,p4,a1).
tparc(t2,p3,a1).
tparc(t3,p1,a2).
tparc(t4,p2,a2).
tparc(t5,p9,a3).
tparc(t6,p8,a1).
tparc(t7,p5,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p5,a2,0).
holdsbonds(p3,a1,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
