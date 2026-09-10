%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarcb(p0,t0,a0,a1).
ptarc(p0,t3,a1).
ptarc(p0,t3,a2).
ptarcb(p0,t3,a0,a3).
ptarc(p3,t6,a1).
ptarc(p4,t4,a1).
ptarcb(p5,t1,a0,a1).
ptarc(p6,t5,a2).
ptarc(p8,t2,a0).
ptarc(p8,t2,a3).
ptarc(p8,t2,a2).
ptarc(p9,t7,a2).
tparcb(t0,p9,a0,a1).
tparcb(t1,p4,a0,a1).
tparcb(t2,p1,a0,a2).
tparc(t2,p7,a3).
tparc(t3,p2,a1).
tparcb(t3,p9,a0,a3).
tparcb(t3,p9,a2,a3).
tparc(t4,p3,a1).
tparc(t5,p5,a2).
tparc(t6,p8,a1).
tparc(t7,p6,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holdsbonds(p0,a0,a1,0).
holdsbonds(p0,a0,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
