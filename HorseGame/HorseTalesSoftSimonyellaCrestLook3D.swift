import SceneKit
import UIKit

/// Soft HT SoftSimonyellaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSimonyellaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOviBlooms(on: root)
        addOviStems(on: root)
        addOviLeaves(on: root)
        addOviBees(on: root)
        addOviDew(on: root)
        addOviGrass(on: root)
        addOviButterfly(on: root)
        addOviStone(on: root)
        addOviSoil(on: root)
        addOviCloth(on: root)
        addOviBase(on: root)
        addOviShadow(on: root)
        polishSoftSimonyellaCrestMaterials(on: root)
    }

    private static func addOviBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOviBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOviBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSimonyellaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOviStems(on root: SCNNode) {
        if root.childNode(withName: "htOviStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOviStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSimonyellaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOviLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOviLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOviLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSimonyellaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOviBees(on root: SCNNode) {
        if root.childNode(withName: "htOviBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOviBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSimonyellaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOviDew(on root: SCNNode) {
        if root.childNode(withName: "htOviDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOviDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSimonyellaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOviGrass(on root: SCNNode) {
        if root.childNode(withName: "htOviGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOviGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSimonyellaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOviButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOviButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOviButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSimonyellaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOviStone(on root: SCNNode) {
        if root.childNode(withName: "htOviStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOviStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSimonyellaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOviSoil(on root: SCNNode) {
        if root.childNode(withName: "htOviSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOviSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSimonyellaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOviCloth(on root: SCNNode) {
        if root.childNode(withName: "htOviCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOviCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSimonyellaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOviBase(on root: SCNNode) {
        if root.childNode(withName: "htOviBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOviBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSimonyellaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOviShadow(on root: SCNNode) {
        if root.childNode(withName: "htOviShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOviShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSimonyellaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSimonyellaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
