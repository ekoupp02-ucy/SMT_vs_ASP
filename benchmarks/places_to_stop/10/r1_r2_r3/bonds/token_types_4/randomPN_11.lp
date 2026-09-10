%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a1).
ptarc(p2,t0,a1).
ptarc(p3,t4,a1).
ptarcb(p3,t4,a1,a2).
ptarc(p4,t3,a1).
ptarc(p5,t2,a0).
ptarc(p6,t5,a1).
ptarc(p7,t1,a0).
ptarc(p8,t7,a1).
ptarc(p9,t8,a1).
tparc(t0,p9,a1).
tparc(t1,p2,a0).
tparc(t2,p1,a0).
tparc(t3,p3,a1).
tparc(t4,p6,a1).
tparcb(t4,p6,a1,a2).
tparc(t5,p5,a1).
tparc(t6,p8,a1).
tparc(t7,p7,a1).
tparc(t8,p4,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p5,a0,0).
holdsbonds(p3,a1,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
