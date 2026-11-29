import SceneKit
import UIKit

/// Soft HT SoftCakeServerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCakeServerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDWXBlooms(on: root)
        addDWXStems(on: root)
        addDWXLeaves(on: root)
        addDWXBees(on: root)
        addDWXDew(on: root)
        addDWXGrass(on: root)
        addDWXButterfly(on: root)
        addDWXStone(on: root)
        addDWXSoil(on: root)
        addDWXCloth(on: root)
        addDWXBase(on: root)
        addDWXShadow(on: root)
        polishSoftCakeServerMossCrestMaterials(on: root)
    }

    private static func addDWXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDWXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCakeServerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWXStems(on root: SCNNode) {
        if root.childNode(withName: "htDWXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCakeServerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDWXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCakeServerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDWXBees(on root: SCNNode) {
        if root.childNode(withName: "htDWXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCakeServerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWXDew(on root: SCNNode) {
        if root.childNode(withName: "htDWXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCakeServerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDWXGrass(on root: SCNNode) {
        if root.childNode(withName: "htDWXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCakeServerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDWXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDWXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCakeServerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWXStone(on root: SCNNode) {
        if root.childNode(withName: "htDWXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCakeServerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWXSoil(on root: SCNNode) {
        if root.childNode(withName: "htDWXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCakeServerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWXCloth(on root: SCNNode) {
        if root.childNode(withName: "htDWXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCakeServerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWXBase(on root: SCNNode) {
        if root.childNode(withName: "htDWXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCakeServerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWXShadow(on root: SCNNode) {
        if root.childNode(withName: "htDWXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCakeServerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCakeServerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
