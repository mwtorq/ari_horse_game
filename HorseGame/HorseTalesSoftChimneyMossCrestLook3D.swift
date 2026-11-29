import SceneKit
import UIKit

/// Soft HT SoftChimneyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChimneyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQnwBlooms(on: root)
        addQnwStems(on: root)
        addQnwLeaves(on: root)
        addQnwBees(on: root)
        addQnwDew(on: root)
        addQnwGrass(on: root)
        addQnwButterfly(on: root)
        addQnwStone(on: root)
        addQnwSoil(on: root)
        addQnwCloth(on: root)
        addQnwBase(on: root)
        addQnwShadow(on: root)
        polishSoftChimneyMossCrestMaterials(on: root)
    }

    private static func addQnwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQnwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQnwBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softChimneyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQnwStems(on root: SCNNode) {
        if root.childNode(withName: "htQnwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQnwStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softChimneyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQnwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQnwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQnwLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softChimneyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQnwBees(on root: SCNNode) {
        if root.childNode(withName: "htQnwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQnwBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softChimneyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQnwDew(on root: SCNNode) {
        if root.childNode(withName: "htQnwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQnwDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softChimneyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQnwGrass(on root: SCNNode) {
        if root.childNode(withName: "htQnwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQnwGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softChimneyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQnwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQnwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQnwButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softChimneyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQnwStone(on root: SCNNode) {
        if root.childNode(withName: "htQnwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQnwStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softChimneyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQnwSoil(on root: SCNNode) {
        if root.childNode(withName: "htQnwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQnwSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softChimneyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQnwCloth(on root: SCNNode) {
        if root.childNode(withName: "htQnwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQnwCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softChimneyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQnwBase(on root: SCNNode) {
        if root.childNode(withName: "htQnwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQnwBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softChimneyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQnwShadow(on root: SCNNode) {
        if root.childNode(withName: "htQnwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQnwShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softChimneyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChimneyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
