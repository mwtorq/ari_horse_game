import SceneKit
import UIKit

/// Soft HT SoftRamalinaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRamalinaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIaiBlooms(on: root)
        addIaiStems(on: root)
        addIaiLeaves(on: root)
        addIaiBees(on: root)
        addIaiDew(on: root)
        addIaiGrass(on: root)
        addIaiButterfly(on: root)
        addIaiStone(on: root)
        addIaiSoil(on: root)
        addIaiCloth(on: root)
        addIaiBase(on: root)
        addIaiShadow(on: root)
        polishSoftRamalinaCrestMaterials(on: root)
    }

    private static func addIaiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIaiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIaiBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRamalinaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIaiStems(on root: SCNNode) {
        if root.childNode(withName: "htIaiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIaiStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRamalinaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIaiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIaiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIaiLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRamalinaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIaiBees(on root: SCNNode) {
        if root.childNode(withName: "htIaiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIaiBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRamalinaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIaiDew(on root: SCNNode) {
        if root.childNode(withName: "htIaiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIaiDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRamalinaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIaiGrass(on root: SCNNode) {
        if root.childNode(withName: "htIaiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIaiGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRamalinaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIaiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIaiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIaiButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRamalinaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIaiStone(on root: SCNNode) {
        if root.childNode(withName: "htIaiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIaiStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRamalinaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIaiSoil(on root: SCNNode) {
        if root.childNode(withName: "htIaiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIaiSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRamalinaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIaiCloth(on root: SCNNode) {
        if root.childNode(withName: "htIaiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIaiCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRamalinaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIaiBase(on root: SCNNode) {
        if root.childNode(withName: "htIaiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIaiBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRamalinaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIaiShadow(on root: SCNNode) {
        if root.childNode(withName: "htIaiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIaiShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRamalinaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRamalinaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
