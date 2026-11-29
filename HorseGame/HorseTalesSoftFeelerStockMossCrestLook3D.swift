import SceneKit
import UIKit

/// Soft HT SoftFeelerStockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeelerStockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEGKBlooms(on: root)
        addEGKStems(on: root)
        addEGKLeaves(on: root)
        addEGKBees(on: root)
        addEGKDew(on: root)
        addEGKGrass(on: root)
        addEGKButterfly(on: root)
        addEGKStone(on: root)
        addEGKSoil(on: root)
        addEGKCloth(on: root)
        addEGKBase(on: root)
        addEGKShadow(on: root)
        polishSoftFeelerStockMossCrestMaterials(on: root)
    }

    private static func addEGKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEGKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeelerStockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGKStems(on root: SCNNode) {
        if root.childNode(withName: "htEGKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeelerStockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEGKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeelerStockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEGKBees(on root: SCNNode) {
        if root.childNode(withName: "htEGKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeelerStockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGKDew(on root: SCNNode) {
        if root.childNode(withName: "htEGKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeelerStockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEGKGrass(on root: SCNNode) {
        if root.childNode(withName: "htEGKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeelerStockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEGKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEGKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeelerStockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGKStone(on root: SCNNode) {
        if root.childNode(withName: "htEGKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeelerStockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGKSoil(on root: SCNNode) {
        if root.childNode(withName: "htEGKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFeelerStockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGKCloth(on root: SCNNode) {
        if root.childNode(withName: "htEGKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFeelerStockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGKBase(on root: SCNNode) {
        if root.childNode(withName: "htEGKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFeelerStockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGKShadow(on root: SCNNode) {
        if root.childNode(withName: "htEGKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFeelerStockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeelerStockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
