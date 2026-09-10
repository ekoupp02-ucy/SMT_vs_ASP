%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a1).
ptarc(p2,t6,a0).
ptarc(p3,t2,a0).
ptarc(p3,t2,a1).
ptarcb(p3,t2,a2,a3).
ptarc(p4,t6,a1).
ptarc(p5,t3,a0).
ptarc(p6,t4,a1).
ptarc(p7,t1,a1).
ptarc(p8,t0,a1).
ptarc(p9,t7,a1).
tparc(t0,p6,a1).
tparc(t1,p9,a1).
tparc(t2,p4,a1).
tparcb(t2,p4,a2,a3).
tparc(t2,p5,a0).
tparc(t3,p2,a0).
tparc(t4,p1,a1).
tparc(t5,p7,a1).
tparc(t6,p8,a0).
tparc(t6,p8,a1).
tparc(t7,p3,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p2,a0,0).
holdsbonds(p3,a2,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
