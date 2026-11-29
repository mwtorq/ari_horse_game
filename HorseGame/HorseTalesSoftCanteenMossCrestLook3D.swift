import SceneKit
import UIKit

/// Soft HT SoftCanteenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCanteenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAifBlooms(on: root)
        addAifStems(on: root)
        addAifLeaves(on: root)
        addAifBees(on: root)
        addAifDew(on: root)
        addAifGrass(on: root)
        addAifButterfly(on: root)
        addAifStone(on: root)
        addAifSoil(on: root)
        addAifCloth(on: root)
        addAifBase(on: root)
        addAifShadow(on: root)
        polishSoftCanteenMossCrestMaterials(on: root)
    }

    private static func addAifBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAifBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAifBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCanteenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAifStems(on root: SCNNode) {
        if root.childNode(withName: "htAifStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAifStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCanteenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAifLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAifLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAifLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCanteenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAifBees(on root: SCNNode) {
        if root.childNode(withName: "htAifBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAifBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCanteenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAifDew(on root: SCNNode) {
        if root.childNode(withName: "htAifDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAifDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCanteenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAifGrass(on root: SCNNode) {
        if root.childNode(withName: "htAifGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAifGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCanteenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAifButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAifButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAifButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCanteenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAifStone(on root: SCNNode) {
        if root.childNode(withName: "htAifStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAifStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCanteenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAifSoil(on root: SCNNode) {
        if root.childNode(withName: "htAifSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAifSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCanteenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAifCloth(on root: SCNNode) {
        if root.childNode(withName: "htAifCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAifCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCanteenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAifBase(on root: SCNNode) {
        if root.childNode(withName: "htAifBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAifBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCanteenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAifShadow(on root: SCNNode) {
        if root.childNode(withName: "htAifShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAifShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCanteenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCanteenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
