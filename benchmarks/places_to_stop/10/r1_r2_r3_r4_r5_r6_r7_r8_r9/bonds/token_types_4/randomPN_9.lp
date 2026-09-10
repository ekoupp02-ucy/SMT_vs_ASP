%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a3).
ptarc(p0,t6,a3).
ptarc(p3,t2,a3).
ptarc(p3,t3,a2).
ptarc(p5,t1,a3).
ptarcb(p5,t1,a1,a2).
ptarc(p7,t5,a2).
ptarcb(p8,t4,a2,a3).
ptarc(p9,t0,a1).
ptarc(p9,t0,a3).
ptarc(p9,t0,a0).
ptarc(p9,t0,a2).
tparc(t0,p4,a0).
tparcb(t0,p1,a1,a2).
tparc(t0,p3,a3).
tparc(t1,p1,a3).
tparcb(t1,p4,a1,a2).
tparc(t2,p3,a3).
tparc(t3,p8,a3).
tparc(t3,p7,a2).
tparcb(t4,p2,a2,a3).
tparc(t5,p5,a2).
tparc(t6,p9,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p5,a1,0).
holds(p9,a0,0).
holdsbonds(p8,a2,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
