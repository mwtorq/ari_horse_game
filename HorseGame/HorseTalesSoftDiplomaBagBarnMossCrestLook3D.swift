import SceneKit
import UIKit

/// Soft HT SoftDiplomaBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiplomaBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJNRBlooms(on: root)
        addJNRStems(on: root)
        addJNRLeaves(on: root)
        addJNRBees(on: root)
        addJNRDew(on: root)
        addJNRGrass(on: root)
        addJNRButterfly(on: root)
        addJNRStone(on: root)
        addJNRSoil(on: root)
        addJNRCloth(on: root)
        addJNRBase(on: root)
        addJNRShadow(on: root)
        polishSoftDiplomaBagBarnMossCrestMaterials(on: root)
    }

    private static func addJNRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJNRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNRBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiplomaBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNRStems(on root: SCNNode) {
        if root.childNode(withName: "htJNRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNRStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiplomaBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJNRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNRLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiplomaBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJNRBees(on root: SCNNode) {
        if root.childNode(withName: "htJNRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNRBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiplomaBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNRDew(on root: SCNNode) {
        if root.childNode(withName: "htJNRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNRDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiplomaBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJNRGrass(on root: SCNNode) {
        if root.childNode(withName: "htJNRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNRGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiplomaBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJNRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJNRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNRButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiplomaBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNRStone(on root: SCNNode) {
        if root.childNode(withName: "htJNRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNRStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiplomaBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNRSoil(on root: SCNNode) {
        if root.childNode(withName: "htJNRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNRSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softDiplomaBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNRCloth(on root: SCNNode) {
        if root.childNode(withName: "htJNRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNRCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softDiplomaBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNRBase(on root: SCNNode) {
        if root.childNode(withName: "htJNRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNRBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softDiplomaBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNRShadow(on root: SCNNode) {
        if root.childNode(withName: "htJNRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNRShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softDiplomaBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiplomaBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
