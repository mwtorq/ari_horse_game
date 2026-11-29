import SceneKit
import UIKit

/// Soft HT SoftAnthocerosCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAnthocerosCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGaaBlooms(on: root)
        addGaaStems(on: root)
        addGaaLeaves(on: root)
        addGaaBees(on: root)
        addGaaDew(on: root)
        addGaaGrass(on: root)
        addGaaButterfly(on: root)
        addGaaStone(on: root)
        addGaaSoil(on: root)
        addGaaCloth(on: root)
        addGaaBase(on: root)
        addGaaShadow(on: root)
        polishSoftAnthocerosCrestMaterials(on: root)
    }

    private static func addGaaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGaaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGaaBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softAnthocerosCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGaaStems(on root: SCNNode) {
        if root.childNode(withName: "htGaaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGaaStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softAnthocerosCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGaaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGaaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGaaLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softAnthocerosCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGaaBees(on root: SCNNode) {
        if root.childNode(withName: "htGaaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGaaBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softAnthocerosCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGaaDew(on root: SCNNode) {
        if root.childNode(withName: "htGaaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGaaDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softAnthocerosCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGaaGrass(on root: SCNNode) {
        if root.childNode(withName: "htGaaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGaaGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softAnthocerosCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGaaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGaaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGaaButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softAnthocerosCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGaaStone(on root: SCNNode) {
        if root.childNode(withName: "htGaaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGaaStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softAnthocerosCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGaaSoil(on root: SCNNode) {
        if root.childNode(withName: "htGaaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGaaSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAnthocerosCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGaaCloth(on root: SCNNode) {
        if root.childNode(withName: "htGaaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGaaCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAnthocerosCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGaaBase(on root: SCNNode) {
        if root.childNode(withName: "htGaaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGaaBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAnthocerosCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGaaShadow(on root: SCNNode) {
        if root.childNode(withName: "htGaaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGaaShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAnthocerosCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAnthocerosCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
