%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a0).
ptarc(p2,t8,a2).
ptarc(p3,t7,a2).
ptarc(p4,t0,a1).
ptarcb(p4,t0,a0,a1).
ptarc(p5,t4,a0).
ptarc(p6,t1,a2).
ptarc(p7,t5,a0).
ptarc(p8,t2,a2).
ptarc(p9,t3,a0).
tparc(t0,p1,a1).
tparcb(t0,p1,a0,a1).
tparc(t1,p3,a2).
tparc(t2,p2,a2).
tparc(t3,p5,a0).
tparc(t4,p4,a0).
tparc(t5,p6,a0).
tparc(t6,p7,a0).
tparc(t7,p8,a2).
tparc(t8,p9,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p2,a2,0).
holdsbonds(p4,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
