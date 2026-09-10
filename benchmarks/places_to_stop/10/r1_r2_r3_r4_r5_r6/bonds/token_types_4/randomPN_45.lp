%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a0).
ptarc(p0,t1,a2).
ptarc(p0,t1,a1).
ptarc(p0,t1,a3).
ptarc(p0,t2,a2).
ptarc(p6,t0,a0).
ptarc(p6,t0,a1).
ptarcb(p6,t0,a2,a3).
ptarc(p7,t3,a3).
ptarc(p8,t4,a3).
ptarc(p9,t5,a2).
tparc(t0,p4,a0).
tparc(t0,p4,a1).
tparcb(t0,p4,a2,a3).
tparc(t1,p1,a3).
tparc(t1,p2,a0).
tparcb(t1,p4,a1,a2).
tparc(t2,p6,a2).
tparc(t3,p3,a3).
tparc(t4,p2,a3).
tparc(t5,p8,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holdsbonds(p6,a2,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
