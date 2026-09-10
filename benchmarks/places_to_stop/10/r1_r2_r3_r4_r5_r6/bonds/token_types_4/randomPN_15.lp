%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a3).
ptarc(p2,t0,a2).
ptarc(p2,t0,a1).
ptarcb(p2,t0,a0,a3).
ptarc(p6,t1,a0).
ptarc(p7,t3,a0).
ptarc(p9,t4,a1).
tparc(t0,p4,a2).
tparc(t0,p5,a1).
tparcb(t0,p8,a0,a3).
tparc(t1,p2,a0).
tparc(t2,p6,a3).
tparc(t3,p1,a0).
tparc(t4,p7,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p2,a1,0).
holds(p2,a2,0).
holdsbonds(p2,a0,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
