import SceneKit
import UIKit

/// Soft HT SoftScallionRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScallionRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAHTBlooms(on: root)
        addAHTStems(on: root)
        addAHTLeaves(on: root)
        addAHTBees(on: root)
        addAHTDew(on: root)
        addAHTGrass(on: root)
        addAHTButterfly(on: root)
        addAHTStone(on: root)
        addAHTSoil(on: root)
        addAHTCloth(on: root)
        addAHTBase(on: root)
        addAHTShadow(on: root)
        polishSoftScallionRowMossCrestMaterials(on: root)
    }

    private static func addAHTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAHTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHTBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softScallionRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHTStems(on root: SCNNode) {
        if root.childNode(withName: "htAHTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHTStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softScallionRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAHTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHTLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softScallionRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAHTBees(on root: SCNNode) {
        if root.childNode(withName: "htAHTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHTBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softScallionRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHTDew(on root: SCNNode) {
        if root.childNode(withName: "htAHTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHTDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softScallionRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAHTGrass(on root: SCNNode) {
        if root.childNode(withName: "htAHTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHTGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softScallionRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAHTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAHTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHTButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softScallionRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHTStone(on root: SCNNode) {
        if root.childNode(withName: "htAHTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHTStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softScallionRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHTSoil(on root: SCNNode) {
        if root.childNode(withName: "htAHTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHTSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScallionRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHTCloth(on root: SCNNode) {
        if root.childNode(withName: "htAHTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHTCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScallionRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHTBase(on root: SCNNode) {
        if root.childNode(withName: "htAHTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHTBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScallionRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHTShadow(on root: SCNNode) {
        if root.childNode(withName: "htAHTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHTShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScallionRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScallionRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
