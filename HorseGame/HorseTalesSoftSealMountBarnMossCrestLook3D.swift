import SceneKit
import UIKit

/// Soft HT SoftSealMountBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSealMountBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJKSBlooms(on: root)
        addJKSStems(on: root)
        addJKSLeaves(on: root)
        addJKSBees(on: root)
        addJKSDew(on: root)
        addJKSGrass(on: root)
        addJKSButterfly(on: root)
        addJKSStone(on: root)
        addJKSSoil(on: root)
        addJKSCloth(on: root)
        addJKSBase(on: root)
        addJKSShadow(on: root)
        polishSoftSealMountBarnMossCrestMaterials(on: root)
    }

    private static func addJKSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJKSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSealMountBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKSStems(on root: SCNNode) {
        if root.childNode(withName: "htJKSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSealMountBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJKSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSealMountBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJKSBees(on root: SCNNode) {
        if root.childNode(withName: "htJKSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSealMountBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKSDew(on root: SCNNode) {
        if root.childNode(withName: "htJKSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSealMountBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJKSGrass(on root: SCNNode) {
        if root.childNode(withName: "htJKSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSealMountBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJKSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJKSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSealMountBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKSStone(on root: SCNNode) {
        if root.childNode(withName: "htJKSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSealMountBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKSSoil(on root: SCNNode) {
        if root.childNode(withName: "htJKSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSealMountBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKSCloth(on root: SCNNode) {
        if root.childNode(withName: "htJKSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSealMountBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKSBase(on root: SCNNode) {
        if root.childNode(withName: "htJKSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSealMountBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKSShadow(on root: SCNNode) {
        if root.childNode(withName: "htJKSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSealMountBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSealMountBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
