%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a3).
ptarc(p2,t5,a3).
ptarc(p4,t2,a2).
ptarc(p4,t2,a3).
ptarc(p4,t2,a0).
ptarc(p4,t4,a1).
ptarcb(p4,t4,a2,a3).
ptarc(p5,t0,a0).
ptarc(p5,t0,a3).
ptarc(p5,t0,a2).
ptarc(p6,t3,a3).
ptarc(p8,t0,a1).
ptarc(p9,t6,a0).
tparc(t0,p7,a2).
tparc(t0,p9,a0).
tparcb(t0,p3,a1,a3).
tparc(t1,p6,a3).
tparc(t2,p2,a2).
tparc(t2,p2,a3).
tparc(t2,p5,a0).
tparc(t3,p4,a3).
tparcb(t4,p2,a2,a3).
tparc(t4,p5,a1).
tparc(t5,p8,a3).
tparc(t6,p1,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p4,a0,0).
holds(p4,a1,0).
holdsbonds(p4,a2,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
