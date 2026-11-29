import SceneKit
import UIKit

/// Soft HT SoftNumberSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNumberSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIMPBlooms(on: root)
        addIMPStems(on: root)
        addIMPLeaves(on: root)
        addIMPBees(on: root)
        addIMPDew(on: root)
        addIMPGrass(on: root)
        addIMPButterfly(on: root)
        addIMPStone(on: root)
        addIMPSoil(on: root)
        addIMPCloth(on: root)
        addIMPBase(on: root)
        addIMPShadow(on: root)
        polishSoftNumberSprayMossCrestMaterials(on: root)
    }

    private static func addIMPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIMPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMPBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softNumberSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMPStems(on root: SCNNode) {
        if root.childNode(withName: "htIMPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMPStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softNumberSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIMPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMPLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softNumberSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIMPBees(on root: SCNNode) {
        if root.childNode(withName: "htIMPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMPBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softNumberSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMPDew(on root: SCNNode) {
        if root.childNode(withName: "htIMPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMPDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softNumberSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIMPGrass(on root: SCNNode) {
        if root.childNode(withName: "htIMPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMPGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softNumberSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIMPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIMPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMPButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softNumberSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMPStone(on root: SCNNode) {
        if root.childNode(withName: "htIMPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMPStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softNumberSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMPSoil(on root: SCNNode) {
        if root.childNode(withName: "htIMPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMPSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNumberSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMPCloth(on root: SCNNode) {
        if root.childNode(withName: "htIMPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMPCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNumberSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMPBase(on root: SCNNode) {
        if root.childNode(withName: "htIMPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMPBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNumberSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMPShadow(on root: SCNNode) {
        if root.childNode(withName: "htIMPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMPShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNumberSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNumberSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
