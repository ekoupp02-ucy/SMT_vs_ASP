%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a1).
ptarc(p3,t5,a1).
ptarc(p4,t2,a1).
ptarc(p5,t3,a1).
ptarc(p6,t4,a3).
ptarc(p6,t4,a1).
ptarc(p6,t4,a2).
ptarc(p8,t0,a3).
ptarc(p8,t0,a1).
ptarcb(p8,t0,a0,a2).
tparc(t0,p2,a1).
tparc(t0,p6,a3).
tparcb(t0,p9,a0,a2).
tparc(t1,p4,a1).
tparc(t2,p5,a1).
tparc(t3,p3,a1).
tparc(t4,p7,a2).
tparcb(t4,p1,a1,a3).
tparc(t5,p8,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p6,a3,0).
holdsbonds(p8,a0,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
