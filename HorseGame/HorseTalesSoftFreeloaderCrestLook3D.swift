import SceneKit
import UIKit

/// Soft HT SoftFreeloaderCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFreeloaderCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCviBlooms(on: root)
        addCviStems(on: root)
        addCviLeaves(on: root)
        addCviBees(on: root)
        addCviDew(on: root)
        addCviGrass(on: root)
        addCviButterfly(on: root)
        addCviStone(on: root)
        addCviSoil(on: root)
        addCviCloth(on: root)
        addCviBase(on: root)
        addCviShadow(on: root)
        polishSoftFreeloaderCrestMaterials(on: root)
    }

    private static func addCviBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCviBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCviBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFreeloaderCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCviStems(on root: SCNNode) {
        if root.childNode(withName: "htCviStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCviStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFreeloaderCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCviLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCviLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCviLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFreeloaderCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCviBees(on root: SCNNode) {
        if root.childNode(withName: "htCviBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCviBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFreeloaderCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCviDew(on root: SCNNode) {
        if root.childNode(withName: "htCviDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCviDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFreeloaderCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCviGrass(on root: SCNNode) {
        if root.childNode(withName: "htCviGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCviGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFreeloaderCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCviButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCviButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCviButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFreeloaderCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCviStone(on root: SCNNode) {
        if root.childNode(withName: "htCviStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCviStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFreeloaderCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCviSoil(on root: SCNNode) {
        if root.childNode(withName: "htCviSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCviSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFreeloaderCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCviCloth(on root: SCNNode) {
        if root.childNode(withName: "htCviCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCviCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFreeloaderCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCviBase(on root: SCNNode) {
        if root.childNode(withName: "htCviBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCviBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFreeloaderCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCviShadow(on root: SCNNode) {
        if root.childNode(withName: "htCviShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCviShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFreeloaderCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFreeloaderCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
