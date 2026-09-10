%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a2).
ptarc(p4,t1,a0).
ptarc(p6,t3,a2).
ptarcb(p6,t3,a1,a3).
ptarc(p8,t0,a3).
ptarc(p8,t0,a1).
ptarc(p8,t0,a2).
ptarc(p8,t0,a0).
ptarc(p9,t4,a3).
tparc(t0,p1,a1).
tparc(t0,p3,a2).
tparc(t0,p5,a3).
tparc(t0,p7,a0).
tparc(t1,p2,a0).
tparc(t2,p6,a2).
tparc(t3,p8,a2).
tparcb(t3,p8,a1,a3).
tparc(t4,p4,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p4,a0,0).
holdsbonds(p6,a1,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
