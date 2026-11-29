import SceneKit
import UIKit

/// Soft HT SoftPaddyRiceRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPaddyRiceRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAEZBlooms(on: root)
        addAEZStems(on: root)
        addAEZLeaves(on: root)
        addAEZBees(on: root)
        addAEZDew(on: root)
        addAEZGrass(on: root)
        addAEZButterfly(on: root)
        addAEZStone(on: root)
        addAEZSoil(on: root)
        addAEZCloth(on: root)
        addAEZBase(on: root)
        addAEZShadow(on: root)
        polishSoftPaddyRiceRowMossCrestMaterials(on: root)
    }

    private static func addAEZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAEZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEZBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPaddyRiceRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEZStems(on root: SCNNode) {
        if root.childNode(withName: "htAEZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEZStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPaddyRiceRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAEZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAEZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEZLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPaddyRiceRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAEZBees(on root: SCNNode) {
        if root.childNode(withName: "htAEZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEZBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPaddyRiceRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEZDew(on root: SCNNode) {
        if root.childNode(withName: "htAEZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEZDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPaddyRiceRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAEZGrass(on root: SCNNode) {
        if root.childNode(withName: "htAEZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEZGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPaddyRiceRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAEZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAEZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEZButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPaddyRiceRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEZStone(on root: SCNNode) {
        if root.childNode(withName: "htAEZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEZStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPaddyRiceRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAEZSoil(on root: SCNNode) {
        if root.childNode(withName: "htAEZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEZSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPaddyRiceRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEZCloth(on root: SCNNode) {
        if root.childNode(withName: "htAEZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEZCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPaddyRiceRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEZBase(on root: SCNNode) {
        if root.childNode(withName: "htAEZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEZBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPaddyRiceRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEZShadow(on root: SCNNode) {
        if root.childNode(withName: "htAEZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEZShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPaddyRiceRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPaddyRiceRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
