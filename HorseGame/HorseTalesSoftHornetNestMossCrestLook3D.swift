import SceneKit
import UIKit

/// Soft HT SoftHornetNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHornetNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGhwBlooms(on: root)
        addGhwStems(on: root)
        addGhwLeaves(on: root)
        addGhwBees(on: root)
        addGhwDew(on: root)
        addGhwGrass(on: root)
        addGhwButterfly(on: root)
        addGhwStone(on: root)
        addGhwSoil(on: root)
        addGhwCloth(on: root)
        addGhwBase(on: root)
        addGhwShadow(on: root)
        polishSoftHornetNestMossCrestMaterials(on: root)
    }

    private static func addGhwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGhwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhwBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHornetNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGhwStems(on root: SCNNode) {
        if root.childNode(withName: "htGhwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhwStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHornetNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGhwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGhwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhwLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHornetNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGhwBees(on root: SCNNode) {
        if root.childNode(withName: "htGhwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhwBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHornetNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGhwDew(on root: SCNNode) {
        if root.childNode(withName: "htGhwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhwDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHornetNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGhwGrass(on root: SCNNode) {
        if root.childNode(withName: "htGhwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhwGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHornetNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGhwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGhwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhwButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHornetNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGhwStone(on root: SCNNode) {
        if root.childNode(withName: "htGhwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhwStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHornetNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGhwSoil(on root: SCNNode) {
        if root.childNode(withName: "htGhwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhwSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHornetNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGhwCloth(on root: SCNNode) {
        if root.childNode(withName: "htGhwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhwCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHornetNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGhwBase(on root: SCNNode) {
        if root.childNode(withName: "htGhwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhwBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHornetNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGhwShadow(on root: SCNNode) {
        if root.childNode(withName: "htGhwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGhwShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHornetNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHornetNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
