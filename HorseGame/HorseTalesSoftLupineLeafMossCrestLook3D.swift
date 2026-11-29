import SceneKit
import UIKit

/// Soft HT SoftLupineLeafMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLupineLeafMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGkwBlooms(on: root)
        addGkwStems(on: root)
        addGkwLeaves(on: root)
        addGkwBees(on: root)
        addGkwDew(on: root)
        addGkwGrass(on: root)
        addGkwButterfly(on: root)
        addGkwStone(on: root)
        addGkwSoil(on: root)
        addGkwCloth(on: root)
        addGkwBase(on: root)
        addGkwShadow(on: root)
        polishSoftLupineLeafMossCrestMaterials(on: root)
    }

    private static func addGkwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGkwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGkwBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softLupineLeafMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGkwStems(on root: SCNNode) {
        if root.childNode(withName: "htGkwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGkwStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softLupineLeafMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGkwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGkwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGkwLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softLupineLeafMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGkwBees(on root: SCNNode) {
        if root.childNode(withName: "htGkwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGkwBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softLupineLeafMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGkwDew(on root: SCNNode) {
        if root.childNode(withName: "htGkwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGkwDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softLupineLeafMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGkwGrass(on root: SCNNode) {
        if root.childNode(withName: "htGkwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGkwGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softLupineLeafMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGkwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGkwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGkwButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softLupineLeafMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGkwStone(on root: SCNNode) {
        if root.childNode(withName: "htGkwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGkwStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softLupineLeafMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGkwSoil(on root: SCNNode) {
        if root.childNode(withName: "htGkwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGkwSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLupineLeafMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGkwCloth(on root: SCNNode) {
        if root.childNode(withName: "htGkwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGkwCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLupineLeafMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGkwBase(on root: SCNNode) {
        if root.childNode(withName: "htGkwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGkwBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLupineLeafMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGkwShadow(on root: SCNNode) {
        if root.childNode(withName: "htGkwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGkwShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLupineLeafMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLupineLeafMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
