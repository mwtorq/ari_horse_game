import SceneKit
import UIKit

/// Soft HT SoftPomeloRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPomeloRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addALZBlooms(on: root)
        addALZStems(on: root)
        addALZLeaves(on: root)
        addALZBees(on: root)
        addALZDew(on: root)
        addALZGrass(on: root)
        addALZButterfly(on: root)
        addALZStone(on: root)
        addALZSoil(on: root)
        addALZCloth(on: root)
        addALZBase(on: root)
        addALZShadow(on: root)
        polishSoftPomeloRowMossCrestMaterials(on: root)
    }

    private static func addALZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htALZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALZBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPomeloRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALZStems(on root: SCNNode) {
        if root.childNode(withName: "htALZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALZStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPomeloRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htALZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALZLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPomeloRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addALZBees(on root: SCNNode) {
        if root.childNode(withName: "htALZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALZBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPomeloRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALZDew(on root: SCNNode) {
        if root.childNode(withName: "htALZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALZDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPomeloRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addALZGrass(on root: SCNNode) {
        if root.childNode(withName: "htALZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALZGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPomeloRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addALZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htALZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALZButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPomeloRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALZStone(on root: SCNNode) {
        if root.childNode(withName: "htALZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALZStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPomeloRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALZSoil(on root: SCNNode) {
        if root.childNode(withName: "htALZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALZSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPomeloRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALZCloth(on root: SCNNode) {
        if root.childNode(withName: "htALZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALZCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPomeloRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALZBase(on root: SCNNode) {
        if root.childNode(withName: "htALZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALZBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPomeloRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALZShadow(on root: SCNNode) {
        if root.childNode(withName: "htALZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALZShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPomeloRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPomeloRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
