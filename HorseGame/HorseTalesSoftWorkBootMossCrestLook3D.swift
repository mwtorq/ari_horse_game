import SceneKit
import UIKit

/// Soft HT SoftWorkBootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWorkBootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCXZBlooms(on: root)
        addCXZStems(on: root)
        addCXZLeaves(on: root)
        addCXZBees(on: root)
        addCXZDew(on: root)
        addCXZGrass(on: root)
        addCXZButterfly(on: root)
        addCXZStone(on: root)
        addCXZSoil(on: root)
        addCXZCloth(on: root)
        addCXZBase(on: root)
        addCXZShadow(on: root)
        polishSoftWorkBootMossCrestMaterials(on: root)
    }

    private static func addCXZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCXZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXZBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWorkBootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXZStems(on root: SCNNode) {
        if root.childNode(withName: "htCXZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXZStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWorkBootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCXZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXZLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWorkBootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCXZBees(on root: SCNNode) {
        if root.childNode(withName: "htCXZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXZBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWorkBootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXZDew(on root: SCNNode) {
        if root.childNode(withName: "htCXZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXZDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWorkBootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCXZGrass(on root: SCNNode) {
        if root.childNode(withName: "htCXZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXZGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWorkBootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCXZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCXZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXZButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWorkBootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXZStone(on root: SCNNode) {
        if root.childNode(withName: "htCXZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXZStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWorkBootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXZSoil(on root: SCNNode) {
        if root.childNode(withName: "htCXZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXZSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWorkBootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXZCloth(on root: SCNNode) {
        if root.childNode(withName: "htCXZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXZCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWorkBootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXZBase(on root: SCNNode) {
        if root.childNode(withName: "htCXZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXZBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWorkBootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXZShadow(on root: SCNNode) {
        if root.childNode(withName: "htCXZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXZShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWorkBootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWorkBootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
