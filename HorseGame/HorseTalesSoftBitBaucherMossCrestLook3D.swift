import SceneKit
import UIKit

/// Soft HT SoftBitBaucherMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitBaucherMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHZHBlooms(on: root)
        addHZHStems(on: root)
        addHZHLeaves(on: root)
        addHZHBees(on: root)
        addHZHDew(on: root)
        addHZHGrass(on: root)
        addHZHButterfly(on: root)
        addHZHStone(on: root)
        addHZHSoil(on: root)
        addHZHCloth(on: root)
        addHZHBase(on: root)
        addHZHShadow(on: root)
        polishSoftBitBaucherMossCrestMaterials(on: root)
    }

    private static func addHZHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHZHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZHBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitBaucherMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZHStems(on root: SCNNode) {
        if root.childNode(withName: "htHZHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZHStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitBaucherMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHZHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZHLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitBaucherMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHZHBees(on root: SCNNode) {
        if root.childNode(withName: "htHZHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZHBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitBaucherMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZHDew(on root: SCNNode) {
        if root.childNode(withName: "htHZHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZHDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitBaucherMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHZHGrass(on root: SCNNode) {
        if root.childNode(withName: "htHZHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZHGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitBaucherMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHZHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHZHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZHButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitBaucherMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZHStone(on root: SCNNode) {
        if root.childNode(withName: "htHZHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZHStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitBaucherMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZHSoil(on root: SCNNode) {
        if root.childNode(withName: "htHZHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZHSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBitBaucherMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZHCloth(on root: SCNNode) {
        if root.childNode(withName: "htHZHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZHCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBitBaucherMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZHBase(on root: SCNNode) {
        if root.childNode(withName: "htHZHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZHBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBitBaucherMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZHShadow(on root: SCNNode) {
        if root.childNode(withName: "htHZHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZHShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBitBaucherMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitBaucherMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
