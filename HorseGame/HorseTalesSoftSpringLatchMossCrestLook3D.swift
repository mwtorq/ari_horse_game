import SceneKit
import UIKit

/// Soft HT SoftSpringLatchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpringLatchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCOHBlooms(on: root)
        addCOHStems(on: root)
        addCOHLeaves(on: root)
        addCOHBees(on: root)
        addCOHDew(on: root)
        addCOHGrass(on: root)
        addCOHButterfly(on: root)
        addCOHStone(on: root)
        addCOHSoil(on: root)
        addCOHCloth(on: root)
        addCOHBase(on: root)
        addCOHShadow(on: root)
        polishSoftSpringLatchMossCrestMaterials(on: root)
    }

    private static func addCOHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCOHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpringLatchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOHStems(on root: SCNNode) {
        if root.childNode(withName: "htCOHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpringLatchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCOHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpringLatchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCOHBees(on root: SCNNode) {
        if root.childNode(withName: "htCOHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpringLatchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOHDew(on root: SCNNode) {
        if root.childNode(withName: "htCOHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpringLatchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCOHGrass(on root: SCNNode) {
        if root.childNode(withName: "htCOHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpringLatchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCOHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCOHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpringLatchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOHStone(on root: SCNNode) {
        if root.childNode(withName: "htCOHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpringLatchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOHSoil(on root: SCNNode) {
        if root.childNode(withName: "htCOHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpringLatchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOHCloth(on root: SCNNode) {
        if root.childNode(withName: "htCOHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpringLatchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOHBase(on root: SCNNode) {
        if root.childNode(withName: "htCOHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpringLatchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOHShadow(on root: SCNNode) {
        if root.childNode(withName: "htCOHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpringLatchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpringLatchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
