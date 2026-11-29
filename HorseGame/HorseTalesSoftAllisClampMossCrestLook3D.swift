import SceneKit
import UIKit

/// Soft HT SoftAllisClampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAllisClampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCJVBlooms(on: root)
        addCJVStems(on: root)
        addCJVLeaves(on: root)
        addCJVBees(on: root)
        addCJVDew(on: root)
        addCJVGrass(on: root)
        addCJVButterfly(on: root)
        addCJVStone(on: root)
        addCJVSoil(on: root)
        addCJVCloth(on: root)
        addCJVBase(on: root)
        addCJVShadow(on: root)
        polishSoftAllisClampMossCrestMaterials(on: root)
    }

    private static func addCJVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCJVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJVBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softAllisClampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJVStems(on root: SCNNode) {
        if root.childNode(withName: "htCJVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJVStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softAllisClampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCJVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJVLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softAllisClampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCJVBees(on root: SCNNode) {
        if root.childNode(withName: "htCJVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJVBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softAllisClampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJVDew(on root: SCNNode) {
        if root.childNode(withName: "htCJVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJVDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softAllisClampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCJVGrass(on root: SCNNode) {
        if root.childNode(withName: "htCJVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJVGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softAllisClampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCJVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCJVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJVButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softAllisClampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJVStone(on root: SCNNode) {
        if root.childNode(withName: "htCJVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJVStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softAllisClampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJVSoil(on root: SCNNode) {
        if root.childNode(withName: "htCJVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJVSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAllisClampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJVCloth(on root: SCNNode) {
        if root.childNode(withName: "htCJVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJVCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAllisClampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJVBase(on root: SCNNode) {
        if root.childNode(withName: "htCJVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJVBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAllisClampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJVShadow(on root: SCNNode) {
        if root.childNode(withName: "htCJVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJVShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAllisClampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAllisClampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
