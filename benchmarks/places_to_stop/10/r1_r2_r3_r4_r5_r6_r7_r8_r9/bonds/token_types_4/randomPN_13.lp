%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a1).
ptarc(p2,t0,a3).
ptarc(p3,t6,a3).
ptarc(p4,t5,a0).
ptarc(p5,t3,a0).
ptarc(p6,t4,a3).
ptarcb(p6,t4,a2,a3).
ptarc(p7,t2,a0).
ptarc(p8,t0,a2).
ptarc(p9,t7,a3).
tparc(t0,p8,a2).
tparc(t0,p9,a3).
tparc(t1,p2,a1).
tparc(t2,p4,a0).
tparc(t3,p1,a0).
tparc(t4,p5,a3).
tparcb(t4,p5,a2,a3).
tparc(t5,p6,a0).
tparc(t6,p7,a3).
tparc(t7,p3,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p4,a0,0).
holdsbonds(p6,a2,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
