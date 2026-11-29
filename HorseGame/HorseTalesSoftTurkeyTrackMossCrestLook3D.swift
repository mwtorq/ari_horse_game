import SceneKit
import UIKit

/// Soft HT SoftTurkeyTrackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTurkeyTrackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAiqBlooms(on: root)
        addAiqStems(on: root)
        addAiqLeaves(on: root)
        addAiqBees(on: root)
        addAiqDew(on: root)
        addAiqGrass(on: root)
        addAiqButterfly(on: root)
        addAiqStone(on: root)
        addAiqSoil(on: root)
        addAiqCloth(on: root)
        addAiqBase(on: root)
        addAiqShadow(on: root)
        polishSoftTurkeyTrackMossCrestMaterials(on: root)
    }

    private static func addAiqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAiqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAiqBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTurkeyTrackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAiqStems(on root: SCNNode) {
        if root.childNode(withName: "htAiqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAiqStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTurkeyTrackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAiqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAiqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAiqLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTurkeyTrackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAiqBees(on root: SCNNode) {
        if root.childNode(withName: "htAiqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAiqBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTurkeyTrackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAiqDew(on root: SCNNode) {
        if root.childNode(withName: "htAiqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAiqDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTurkeyTrackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAiqGrass(on root: SCNNode) {
        if root.childNode(withName: "htAiqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAiqGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTurkeyTrackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAiqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAiqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAiqButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTurkeyTrackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAiqStone(on root: SCNNode) {
        if root.childNode(withName: "htAiqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAiqStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTurkeyTrackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAiqSoil(on root: SCNNode) {
        if root.childNode(withName: "htAiqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAiqSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTurkeyTrackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAiqCloth(on root: SCNNode) {
        if root.childNode(withName: "htAiqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAiqCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTurkeyTrackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAiqBase(on root: SCNNode) {
        if root.childNode(withName: "htAiqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAiqBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTurkeyTrackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAiqShadow(on root: SCNNode) {
        if root.childNode(withName: "htAiqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAiqShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTurkeyTrackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTurkeyTrackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
