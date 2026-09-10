%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a1).
ptarc(p2,t0,a2).
ptarc(p3,t2,a0).
ptarc(p5,t3,a2).
ptarc(p6,t4,a0).
ptarc(p7,t5,a3).
ptarcb(p8,t1,a0,a3).
ptarc(p9,t7,a1).
tparc(t0,p1,a2).
tparcb(t1,p6,a0,a3).
tparc(t2,p2,a0).
tparc(t3,p4,a2).
tparc(t4,p3,a0).
tparc(t5,p5,a3).
tparc(t6,p9,a1).
tparc(t7,p8,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p2,a2,0).
holdsbonds(p8,a0,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
