import SceneKit
import UIKit

/// Soft HT SoftClearCoatCanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftClearCoatCanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEPWBlooms(on: root)
        addEPWStems(on: root)
        addEPWLeaves(on: root)
        addEPWBees(on: root)
        addEPWDew(on: root)
        addEPWGrass(on: root)
        addEPWButterfly(on: root)
        addEPWStone(on: root)
        addEPWSoil(on: root)
        addEPWCloth(on: root)
        addEPWBase(on: root)
        addEPWShadow(on: root)
        polishSoftClearCoatCanMossCrestMaterials(on: root)
    }

    private static func addEPWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEPWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softClearCoatCanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPWStems(on root: SCNNode) {
        if root.childNode(withName: "htEPWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softClearCoatCanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEPWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softClearCoatCanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEPWBees(on root: SCNNode) {
        if root.childNode(withName: "htEPWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softClearCoatCanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPWDew(on root: SCNNode) {
        if root.childNode(withName: "htEPWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softClearCoatCanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEPWGrass(on root: SCNNode) {
        if root.childNode(withName: "htEPWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softClearCoatCanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEPWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEPWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softClearCoatCanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPWStone(on root: SCNNode) {
        if root.childNode(withName: "htEPWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softClearCoatCanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPWSoil(on root: SCNNode) {
        if root.childNode(withName: "htEPWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softClearCoatCanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPWCloth(on root: SCNNode) {
        if root.childNode(withName: "htEPWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softClearCoatCanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPWBase(on root: SCNNode) {
        if root.childNode(withName: "htEPWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softClearCoatCanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPWShadow(on root: SCNNode) {
        if root.childNode(withName: "htEPWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softClearCoatCanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftClearCoatCanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
