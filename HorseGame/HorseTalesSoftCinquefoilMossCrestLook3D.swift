import SceneKit
import UIKit

/// Soft HT SoftCinquefoilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCinquefoilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGteBlooms(on: root)
        addGteStems(on: root)
        addGteLeaves(on: root)
        addGteBees(on: root)
        addGteDew(on: root)
        addGteGrass(on: root)
        addGteButterfly(on: root)
        addGteStone(on: root)
        addGteSoil(on: root)
        addGteCloth(on: root)
        addGteBase(on: root)
        addGteShadow(on: root)
        polishSoftCinquefoilMossCrestMaterials(on: root)
    }

    private static func addGteBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGteBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGteBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCinquefoilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGteStems(on root: SCNNode) {
        if root.childNode(withName: "htGteStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGteStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCinquefoilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGteLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGteLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGteLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCinquefoilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGteBees(on root: SCNNode) {
        if root.childNode(withName: "htGteBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGteBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCinquefoilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGteDew(on root: SCNNode) {
        if root.childNode(withName: "htGteDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGteDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCinquefoilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGteGrass(on root: SCNNode) {
        if root.childNode(withName: "htGteGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGteGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCinquefoilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGteButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGteButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGteButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCinquefoilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGteStone(on root: SCNNode) {
        if root.childNode(withName: "htGteStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGteStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCinquefoilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGteSoil(on root: SCNNode) {
        if root.childNode(withName: "htGteSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGteSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCinquefoilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGteCloth(on root: SCNNode) {
        if root.childNode(withName: "htGteCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGteCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCinquefoilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGteBase(on root: SCNNode) {
        if root.childNode(withName: "htGteBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGteBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCinquefoilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGteShadow(on root: SCNNode) {
        if root.childNode(withName: "htGteShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGteShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCinquefoilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCinquefoilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
