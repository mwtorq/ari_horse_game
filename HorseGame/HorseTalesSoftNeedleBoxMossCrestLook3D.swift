import SceneKit
import UIKit

/// Soft HT SoftNeedleBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCKHBlooms(on: root)
        addCKHStems(on: root)
        addCKHLeaves(on: root)
        addCKHBees(on: root)
        addCKHDew(on: root)
        addCKHGrass(on: root)
        addCKHButterfly(on: root)
        addCKHStone(on: root)
        addCKHSoil(on: root)
        addCKHCloth(on: root)
        addCKHBase(on: root)
        addCKHShadow(on: root)
        polishSoftNeedleBoxMossCrestMaterials(on: root)
    }

    private static func addCKHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCKHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKHStems(on root: SCNNode) {
        if root.childNode(withName: "htCKHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCKHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCKHBees(on root: SCNNode) {
        if root.childNode(withName: "htCKHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKHDew(on root: SCNNode) {
        if root.childNode(withName: "htCKHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCKHGrass(on root: SCNNode) {
        if root.childNode(withName: "htCKHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCKHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCKHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKHStone(on root: SCNNode) {
        if root.childNode(withName: "htCKHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKHSoil(on root: SCNNode) {
        if root.childNode(withName: "htCKHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNeedleBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKHCloth(on root: SCNNode) {
        if root.childNode(withName: "htCKHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNeedleBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKHBase(on root: SCNNode) {
        if root.childNode(withName: "htCKHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNeedleBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKHShadow(on root: SCNNode) {
        if root.childNode(withName: "htCKHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNeedleBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
