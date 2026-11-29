import SceneKit
import UIKit

/// Soft HT SoftCrownSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrownSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJGRBlooms(on: root)
        addJGRStems(on: root)
        addJGRLeaves(on: root)
        addJGRBees(on: root)
        addJGRDew(on: root)
        addJGRGrass(on: root)
        addJGRButterfly(on: root)
        addJGRStone(on: root)
        addJGRSoil(on: root)
        addJGRCloth(on: root)
        addJGRBase(on: root)
        addJGRShadow(on: root)
        polishSoftCrownSignBarnMossCrestMaterials(on: root)
    }

    private static func addJGRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJGRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGRBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrownSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGRStems(on root: SCNNode) {
        if root.childNode(withName: "htJGRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGRStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrownSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJGRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGRLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrownSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJGRBees(on root: SCNNode) {
        if root.childNode(withName: "htJGRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGRBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrownSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGRDew(on root: SCNNode) {
        if root.childNode(withName: "htJGRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGRDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrownSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJGRGrass(on root: SCNNode) {
        if root.childNode(withName: "htJGRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGRGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrownSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJGRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJGRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGRButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrownSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGRStone(on root: SCNNode) {
        if root.childNode(withName: "htJGRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGRStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrownSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGRSoil(on root: SCNNode) {
        if root.childNode(withName: "htJGRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGRSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrownSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGRCloth(on root: SCNNode) {
        if root.childNode(withName: "htJGRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGRCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrownSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGRBase(on root: SCNNode) {
        if root.childNode(withName: "htJGRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGRBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrownSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGRShadow(on root: SCNNode) {
        if root.childNode(withName: "htJGRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGRShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrownSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrownSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
