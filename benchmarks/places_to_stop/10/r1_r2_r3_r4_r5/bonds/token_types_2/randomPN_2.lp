%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a1).
ptarc(p0,t1,a0).
ptarcb(p0,t3,a0,a1).
ptarc(p0,t6,a1).
ptarc(p0,t8,a1).
ptarc(p2,t4,a0).
ptarc(p3,t7,a0).
ptarc(p4,t5,a1).
ptarc(p5,t10,a0).
ptarc(p7,t0,a1).
ptarc(p8,t9,a0).
ptarcb(p9,t2,a0,a1).
tparc(t0,p4,a1).
tparc(t1,p1,a1).
tparc(t1,p1,a0).
tparcb(t2,p1,a0,a1).
tparcb(t3,p1,a0,a1).
tparc(t4,p3,a0).
tparc(t5,p2,a1).
tparc(t6,p4,a1).
tparc(t7,p5,a0).
tparc(t8,p7,a1).
tparc(t9,p6,a0).
tparc(t10,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p0,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
