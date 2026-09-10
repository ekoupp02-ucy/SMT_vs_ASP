%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a2).
ptarc(p0,t2,a3).
ptarcb(p0,t2,a0,a1).
ptarc(p0,t3,a2).
ptarcb(p0,t3,a0,a3).
ptarc(p4,t0,a2).
ptarc(p5,t0,a0).
ptarc(p6,t1,a3).
ptarcb(p7,t4,a0,a3).
ptarc(p8,t5,a1).
ptarc(p9,t6,a3).
tparc(t0,p8,a0).
tparc(t0,p2,a2).
tparc(t1,p1,a3).
tparc(t2,p9,a3).
tparc(t2,p8,a2).
tparcb(t2,p5,a0,a1).
tparcb(t3,p4,a0,a3).
tparcb(t3,p4,a0,a2).
tparcb(t4,p6,a0,a3).
tparc(t5,p3,a1).
tparc(t6,p2,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holdsbonds(p0,a0,a1,0).
holdsbonds(p0,a0,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
