import SceneKit
import UIKit

/// Soft HT SoftWoodlandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWoodlandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWopBlooms(on: root)
        addWopStems(on: root)
        addWopLeaves(on: root)
        addWopBees(on: root)
        addWopDew(on: root)
        addWopGrass(on: root)
        addWopButterfly(on: root)
        addWopStone(on: root)
        addWopSoil(on: root)
        addWopCloth(on: root)
        addWopBase(on: root)
        addWopShadow(on: root)
        polishSoftWoodlandMossCrestMaterials(on: root)
    }

    private static func addWopBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWopBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWopBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWoodlandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWopStems(on root: SCNNode) {
        if root.childNode(withName: "htWopStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWopStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWoodlandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWopLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWopLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWopLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWoodlandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWopBees(on root: SCNNode) {
        if root.childNode(withName: "htWopBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWopBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWoodlandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWopDew(on root: SCNNode) {
        if root.childNode(withName: "htWopDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWopDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWoodlandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWopGrass(on root: SCNNode) {
        if root.childNode(withName: "htWopGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWopGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWoodlandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWopButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWopButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWopButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWoodlandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWopStone(on root: SCNNode) {
        if root.childNode(withName: "htWopStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWopStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWoodlandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWopSoil(on root: SCNNode) {
        if root.childNode(withName: "htWopSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWopSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWoodlandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWopCloth(on root: SCNNode) {
        if root.childNode(withName: "htWopCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWopCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWoodlandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWopBase(on root: SCNNode) {
        if root.childNode(withName: "htWopBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWopBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWoodlandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWopShadow(on root: SCNNode) {
        if root.childNode(withName: "htWopShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWopShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWoodlandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWoodlandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
