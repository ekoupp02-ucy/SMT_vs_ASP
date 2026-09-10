%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a1).
ptarc(p0,t6,a2).
ptarc(p2,t7,a1).
ptarc(p4,t2,a1).
ptarc(p4,t2,a3).
ptarc(p4,t2,a2).
ptarc(p5,t0,a2).
ptarcb(p5,t0,a1,a3).
ptarc(p6,t4,a2).
ptarc(p8,t5,a3).
ptarc(p9,t3,a3).
tparc(t0,p6,a2).
tparcb(t0,p6,a1,a3).
tparc(t1,p2,a1).
tparcb(t2,p3,a1,a2).
tparc(t2,p8,a3).
tparc(t3,p5,a3).
tparc(t4,p1,a2).
tparc(t5,p7,a3).
tparc(t6,p2,a2).
tparc(t7,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holdsbonds(p5,a1,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
