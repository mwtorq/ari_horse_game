import SceneKit
import UIKit

/// Soft HT SoftCrownCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrownCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJGWBlooms(on: root)
        addJGWStems(on: root)
        addJGWLeaves(on: root)
        addJGWBees(on: root)
        addJGWDew(on: root)
        addJGWGrass(on: root)
        addJGWButterfly(on: root)
        addJGWStone(on: root)
        addJGWSoil(on: root)
        addJGWCloth(on: root)
        addJGWBase(on: root)
        addJGWShadow(on: root)
        polishSoftCrownCaseBarnMossCrestMaterials(on: root)
    }

    private static func addJGWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJGWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrownCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGWStems(on root: SCNNode) {
        if root.childNode(withName: "htJGWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrownCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJGWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrownCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJGWBees(on root: SCNNode) {
        if root.childNode(withName: "htJGWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrownCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGWDew(on root: SCNNode) {
        if root.childNode(withName: "htJGWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrownCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJGWGrass(on root: SCNNode) {
        if root.childNode(withName: "htJGWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrownCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJGWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJGWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrownCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGWStone(on root: SCNNode) {
        if root.childNode(withName: "htJGWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrownCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGWSoil(on root: SCNNode) {
        if root.childNode(withName: "htJGWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrownCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGWCloth(on root: SCNNode) {
        if root.childNode(withName: "htJGWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrownCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGWBase(on root: SCNNode) {
        if root.childNode(withName: "htJGWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrownCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGWShadow(on root: SCNNode) {
        if root.childNode(withName: "htJGWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrownCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrownCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
