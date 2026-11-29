import SceneKit
import UIKit

/// Soft HT SoftTriticaleRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTriticaleRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addADZBlooms(on: root)
        addADZStems(on: root)
        addADZLeaves(on: root)
        addADZBees(on: root)
        addADZDew(on: root)
        addADZGrass(on: root)
        addADZButterfly(on: root)
        addADZStone(on: root)
        addADZSoil(on: root)
        addADZCloth(on: root)
        addADZBase(on: root)
        addADZShadow(on: root)
        polishSoftTriticaleRowMossCrestMaterials(on: root)
    }

    private static func addADZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htADZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADZBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softTriticaleRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADZStems(on root: SCNNode) {
        if root.childNode(withName: "htADZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADZStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softTriticaleRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htADZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADZLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softTriticaleRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addADZBees(on root: SCNNode) {
        if root.childNode(withName: "htADZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADZBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softTriticaleRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADZDew(on root: SCNNode) {
        if root.childNode(withName: "htADZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADZDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softTriticaleRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addADZGrass(on root: SCNNode) {
        if root.childNode(withName: "htADZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADZGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softTriticaleRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addADZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htADZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADZButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softTriticaleRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADZStone(on root: SCNNode) {
        if root.childNode(withName: "htADZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADZStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softTriticaleRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADZSoil(on root: SCNNode) {
        if root.childNode(withName: "htADZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADZSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTriticaleRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADZCloth(on root: SCNNode) {
        if root.childNode(withName: "htADZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADZCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTriticaleRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADZBase(on root: SCNNode) {
        if root.childNode(withName: "htADZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADZBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTriticaleRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADZShadow(on root: SCNNode) {
        if root.childNode(withName: "htADZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADZShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTriticaleRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTriticaleRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
