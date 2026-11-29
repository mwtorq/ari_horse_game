import SceneKit
import UIKit

/// Soft HT SoftWonderBarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWonderBarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDAWBlooms(on: root)
        addDAWStems(on: root)
        addDAWLeaves(on: root)
        addDAWBees(on: root)
        addDAWDew(on: root)
        addDAWGrass(on: root)
        addDAWButterfly(on: root)
        addDAWStone(on: root)
        addDAWSoil(on: root)
        addDAWCloth(on: root)
        addDAWBase(on: root)
        addDAWShadow(on: root)
        polishSoftWonderBarMossCrestMaterials(on: root)
    }

    private static func addDAWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDAWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWonderBarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAWStems(on root: SCNNode) {
        if root.childNode(withName: "htDAWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWonderBarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDAWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDAWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWonderBarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDAWBees(on root: SCNNode) {
        if root.childNode(withName: "htDAWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWonderBarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAWDew(on root: SCNNode) {
        if root.childNode(withName: "htDAWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWonderBarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDAWGrass(on root: SCNNode) {
        if root.childNode(withName: "htDAWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWonderBarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDAWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDAWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWonderBarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAWStone(on root: SCNNode) {
        if root.childNode(withName: "htDAWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWonderBarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDAWSoil(on root: SCNNode) {
        if root.childNode(withName: "htDAWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWonderBarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAWCloth(on root: SCNNode) {
        if root.childNode(withName: "htDAWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWonderBarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAWBase(on root: SCNNode) {
        if root.childNode(withName: "htDAWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWonderBarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAWShadow(on root: SCNNode) {
        if root.childNode(withName: "htDAWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWonderBarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWonderBarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
