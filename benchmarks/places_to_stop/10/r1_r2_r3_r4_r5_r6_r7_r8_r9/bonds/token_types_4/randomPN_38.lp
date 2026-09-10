%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a3).
ptarc(p2,t3,a3).
ptarc(p2,t4,a0).
ptarc(p6,t2,a1).
ptarc(p7,t0,a3).
ptarc(p7,t0,a0).
ptarc(p7,t0,a1).
ptarc(p7,t0,a2).
ptarc(p8,t5,a3).
ptarcb(p8,t5,a2,a3).
tparc(t0,p1,a2).
tparc(t0,p4,a3).
tparc(t0,p5,a1).
tparc(t0,p5,a0).
tparc(t1,p8,a3).
tparc(t2,p3,a1).
tparc(t3,p7,a3).
tparc(t4,p7,a0).
tparc(t5,p2,a3).
tparcb(t5,p2,a2,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p2,a0,0).
holds(p6,a1,0).
holdsbonds(p8,a2,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
