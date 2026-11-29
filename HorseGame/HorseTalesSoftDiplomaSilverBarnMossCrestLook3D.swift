import SceneKit
import UIKit

/// Soft HT SoftDiplomaSilverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiplomaSilverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJNLBlooms(on: root)
        addJNLStems(on: root)
        addJNLLeaves(on: root)
        addJNLBees(on: root)
        addJNLDew(on: root)
        addJNLGrass(on: root)
        addJNLButterfly(on: root)
        addJNLStone(on: root)
        addJNLSoil(on: root)
        addJNLCloth(on: root)
        addJNLBase(on: root)
        addJNLShadow(on: root)
        polishSoftDiplomaSilverBarnMossCrestMaterials(on: root)
    }

    private static func addJNLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJNLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiplomaSilverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNLStems(on root: SCNNode) {
        if root.childNode(withName: "htJNLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiplomaSilverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJNLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiplomaSilverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJNLBees(on root: SCNNode) {
        if root.childNode(withName: "htJNLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiplomaSilverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNLDew(on root: SCNNode) {
        if root.childNode(withName: "htJNLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiplomaSilverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJNLGrass(on root: SCNNode) {
        if root.childNode(withName: "htJNLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiplomaSilverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJNLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJNLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiplomaSilverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNLStone(on root: SCNNode) {
        if root.childNode(withName: "htJNLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiplomaSilverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNLSoil(on root: SCNNode) {
        if root.childNode(withName: "htJNLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDiplomaSilverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNLCloth(on root: SCNNode) {
        if root.childNode(withName: "htJNLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDiplomaSilverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNLBase(on root: SCNNode) {
        if root.childNode(withName: "htJNLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDiplomaSilverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNLShadow(on root: SCNNode) {
        if root.childNode(withName: "htJNLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDiplomaSilverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiplomaSilverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
