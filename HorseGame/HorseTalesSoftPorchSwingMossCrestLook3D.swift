import SceneKit
import UIKit

/// Soft HT SoftPorchSwingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPorchSwingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXaiBlooms(on: root)
        addXaiStems(on: root)
        addXaiLeaves(on: root)
        addXaiBees(on: root)
        addXaiDew(on: root)
        addXaiGrass(on: root)
        addXaiButterfly(on: root)
        addXaiStone(on: root)
        addXaiSoil(on: root)
        addXaiCloth(on: root)
        addXaiBase(on: root)
        addXaiShadow(on: root)
        polishSoftPorchSwingMossCrestMaterials(on: root)
    }

    private static func addXaiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXaiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaiBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPorchSwingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXaiStems(on root: SCNNode) {
        if root.childNode(withName: "htXaiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaiStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPorchSwingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXaiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXaiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaiLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPorchSwingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXaiBees(on root: SCNNode) {
        if root.childNode(withName: "htXaiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaiBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPorchSwingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXaiDew(on root: SCNNode) {
        if root.childNode(withName: "htXaiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaiDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPorchSwingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXaiGrass(on root: SCNNode) {
        if root.childNode(withName: "htXaiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaiGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPorchSwingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXaiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXaiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaiButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPorchSwingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXaiStone(on root: SCNNode) {
        if root.childNode(withName: "htXaiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaiStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPorchSwingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXaiSoil(on root: SCNNode) {
        if root.childNode(withName: "htXaiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaiSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPorchSwingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXaiCloth(on root: SCNNode) {
        if root.childNode(withName: "htXaiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaiCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPorchSwingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXaiBase(on root: SCNNode) {
        if root.childNode(withName: "htXaiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaiBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPorchSwingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXaiShadow(on root: SCNNode) {
        if root.childNode(withName: "htXaiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaiShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPorchSwingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPorchSwingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
