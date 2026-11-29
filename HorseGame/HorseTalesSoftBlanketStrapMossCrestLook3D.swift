import SceneKit
import UIKit

/// Soft HT SoftBlanketStrapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlanketStrapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHQHBlooms(on: root)
        addHQHStems(on: root)
        addHQHLeaves(on: root)
        addHQHBees(on: root)
        addHQHDew(on: root)
        addHQHGrass(on: root)
        addHQHButterfly(on: root)
        addHQHStone(on: root)
        addHQHSoil(on: root)
        addHQHCloth(on: root)
        addHQHBase(on: root)
        addHQHShadow(on: root)
        polishSoftBlanketStrapMossCrestMaterials(on: root)
    }

    private static func addHQHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHQHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQHBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlanketStrapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQHStems(on root: SCNNode) {
        if root.childNode(withName: "htHQHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQHStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlanketStrapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHQHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQHLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlanketStrapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHQHBees(on root: SCNNode) {
        if root.childNode(withName: "htHQHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQHBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlanketStrapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQHDew(on root: SCNNode) {
        if root.childNode(withName: "htHQHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQHDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlanketStrapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHQHGrass(on root: SCNNode) {
        if root.childNode(withName: "htHQHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQHGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlanketStrapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHQHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHQHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQHButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlanketStrapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQHStone(on root: SCNNode) {
        if root.childNode(withName: "htHQHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQHStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlanketStrapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQHSoil(on root: SCNNode) {
        if root.childNode(withName: "htHQHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQHSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlanketStrapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQHCloth(on root: SCNNode) {
        if root.childNode(withName: "htHQHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQHCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlanketStrapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQHBase(on root: SCNNode) {
        if root.childNode(withName: "htHQHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQHBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlanketStrapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQHShadow(on root: SCNNode) {
        if root.childNode(withName: "htHQHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQHShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlanketStrapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlanketStrapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
