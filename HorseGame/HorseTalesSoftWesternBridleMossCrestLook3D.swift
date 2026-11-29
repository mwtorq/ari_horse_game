import SceneKit
import UIKit

/// Soft HT SoftWesternBridleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWesternBridleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFIOBlooms(on: root)
        addFIOStems(on: root)
        addFIOLeaves(on: root)
        addFIOBees(on: root)
        addFIODew(on: root)
        addFIOGrass(on: root)
        addFIOButterfly(on: root)
        addFIOStone(on: root)
        addFIOSoil(on: root)
        addFIOCloth(on: root)
        addFIOBase(on: root)
        addFIOShadow(on: root)
        polishSoftWesternBridleMossCrestMaterials(on: root)
    }

    private static func addFIOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFIOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIOBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWesternBridleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIOStems(on root: SCNNode) {
        if root.childNode(withName: "htFIOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIOStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWesternBridleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFIOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFIOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIOLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWesternBridleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFIOBees(on root: SCNNode) {
        if root.childNode(withName: "htFIOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIOBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWesternBridleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIODew(on root: SCNNode) {
        if root.childNode(withName: "htFIODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWesternBridleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFIOGrass(on root: SCNNode) {
        if root.childNode(withName: "htFIOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIOGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWesternBridleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFIOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFIOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIOButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWesternBridleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIOStone(on root: SCNNode) {
        if root.childNode(withName: "htFIOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIOStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWesternBridleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFIOSoil(on root: SCNNode) {
        if root.childNode(withName: "htFIOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIOSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWesternBridleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIOCloth(on root: SCNNode) {
        if root.childNode(withName: "htFIOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIOCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWesternBridleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIOBase(on root: SCNNode) {
        if root.childNode(withName: "htFIOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIOBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWesternBridleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIOShadow(on root: SCNNode) {
        if root.childNode(withName: "htFIOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIOShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWesternBridleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWesternBridleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
