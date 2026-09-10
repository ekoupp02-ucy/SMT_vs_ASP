%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a0).
ptarc(p0,t1,a1).
ptarcb(p0,t1,a2,a3).
ptarc(p0,t4,a3).
ptarc(p4,t0,a1).
ptarc(p7,t2,a0).
ptarc(p7,t2,a3).
ptarc(p7,t2,a1).
ptarc(p7,t2,a2).
ptarc(p8,t3,a3).
ptarc(p9,t0,a2).
ptarc(p9,t0,a3).
ptarc(p9,t0,a0).
tparc(t0,p1,a0).
tparc(t0,p1,a1).
tparc(t0,p2,a2).
tparc(t0,p3,a3).
tparcb(t1,p5,a2,a3).
tparc(t1,p3,a1).
tparc(t1,p1,a0).
tparc(t2,p4,a1).
tparc(t2,p4,a0).
tparc(t2,p9,a2).
tparc(t2,p9,a3).
tparc(t3,p7,a3).
tparc(t4,p8,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holdsbonds(p0,a2,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
