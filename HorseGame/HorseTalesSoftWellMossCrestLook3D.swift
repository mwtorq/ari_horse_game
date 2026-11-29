import SceneKit
import UIKit

/// Soft HT SoftWellMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWellMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYbwBlooms(on: root)
        addYbwStems(on: root)
        addYbwLeaves(on: root)
        addYbwBees(on: root)
        addYbwDew(on: root)
        addYbwGrass(on: root)
        addYbwButterfly(on: root)
        addYbwStone(on: root)
        addYbwSoil(on: root)
        addYbwCloth(on: root)
        addYbwBase(on: root)
        addYbwShadow(on: root)
        polishSoftWellMossCrestMaterials(on: root)
    }

    private static func addYbwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYbwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbwBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWellMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYbwStems(on root: SCNNode) {
        if root.childNode(withName: "htYbwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbwStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWellMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYbwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYbwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbwLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWellMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYbwBees(on root: SCNNode) {
        if root.childNode(withName: "htYbwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbwBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWellMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYbwDew(on root: SCNNode) {
        if root.childNode(withName: "htYbwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbwDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWellMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYbwGrass(on root: SCNNode) {
        if root.childNode(withName: "htYbwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbwGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWellMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYbwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYbwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbwButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWellMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYbwStone(on root: SCNNode) {
        if root.childNode(withName: "htYbwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbwStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWellMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYbwSoil(on root: SCNNode) {
        if root.childNode(withName: "htYbwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbwSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWellMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYbwCloth(on root: SCNNode) {
        if root.childNode(withName: "htYbwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbwCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWellMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYbwBase(on root: SCNNode) {
        if root.childNode(withName: "htYbwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbwBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWellMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYbwShadow(on root: SCNNode) {
        if root.childNode(withName: "htYbwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbwShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWellMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWellMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
