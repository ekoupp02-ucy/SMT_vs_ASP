%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a1).
ptarc(p2,t3,a0).
ptarc(p2,t3,a1).
ptarc(p2,t3,a3).
ptarc(p2,t4,a3).
ptarc(p3,t1,a1).
ptarc(p4,t7,a3).
ptarc(p5,t0,a0).
ptarcb(p7,t6,a0,a3).
ptarc(p8,t0,a1).
ptarc(p9,t5,a1).
ptarc(p9,t5,a2).
ptarc(p9,t5,a0).
tparc(t0,p1,a0).
tparc(t0,p1,a1).
tparc(t1,p2,a1).
tparc(t2,p3,a1).
tparcb(t3,p6,a0,a1).
tparc(t3,p7,a3).
tparc(t4,p4,a3).
tparcb(t5,p8,a1,a2).
tparc(t5,p5,a0).
tparcb(t6,p1,a0,a3).
tparc(t7,p9,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p9,a2,0).
holdsbonds(p7,a0,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
