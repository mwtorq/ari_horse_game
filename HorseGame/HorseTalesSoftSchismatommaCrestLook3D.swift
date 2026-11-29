import SceneKit
import UIKit

/// Soft HT SoftSchismatommaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSchismatommaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGviBlooms(on: root)
        addGviStems(on: root)
        addGviLeaves(on: root)
        addGviBees(on: root)
        addGviDew(on: root)
        addGviGrass(on: root)
        addGviButterfly(on: root)
        addGviStone(on: root)
        addGviSoil(on: root)
        addGviCloth(on: root)
        addGviBase(on: root)
        addGviShadow(on: root)
        polishSoftSchismatommaCrestMaterials(on: root)
    }

    private static func addGviBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGviBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGviBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSchismatommaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGviStems(on root: SCNNode) {
        if root.childNode(withName: "htGviStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGviStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSchismatommaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGviLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGviLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGviLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSchismatommaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGviBees(on root: SCNNode) {
        if root.childNode(withName: "htGviBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGviBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSchismatommaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGviDew(on root: SCNNode) {
        if root.childNode(withName: "htGviDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGviDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSchismatommaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGviGrass(on root: SCNNode) {
        if root.childNode(withName: "htGviGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGviGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSchismatommaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGviButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGviButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGviButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSchismatommaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGviStone(on root: SCNNode) {
        if root.childNode(withName: "htGviStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGviStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSchismatommaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGviSoil(on root: SCNNode) {
        if root.childNode(withName: "htGviSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGviSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSchismatommaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGviCloth(on root: SCNNode) {
        if root.childNode(withName: "htGviCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGviCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSchismatommaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGviBase(on root: SCNNode) {
        if root.childNode(withName: "htGviBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGviBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSchismatommaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGviShadow(on root: SCNNode) {
        if root.childNode(withName: "htGviShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGviShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSchismatommaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSchismatommaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
