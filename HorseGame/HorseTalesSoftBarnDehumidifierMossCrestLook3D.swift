import SceneKit
import UIKit

/// Soft HT SoftBarnDehumidifierMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnDehumidifierMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGQEBlooms(on: root)
        addGQEStems(on: root)
        addGQELeaves(on: root)
        addGQEBees(on: root)
        addGQEDew(on: root)
        addGQEGrass(on: root)
        addGQEButterfly(on: root)
        addGQEStone(on: root)
        addGQESoil(on: root)
        addGQECloth(on: root)
        addGQEBase(on: root)
        addGQEShadow(on: root)
        polishSoftBarnDehumidifierMossCrestMaterials(on: root)
    }

    private static func addGQEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGQEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQEBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnDehumidifierMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQEStems(on root: SCNNode) {
        if root.childNode(withName: "htGQEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQEStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnDehumidifierMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQELeaves(on root: SCNNode) {
        if root.childNode(withName: "htGQELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnDehumidifierMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGQEBees(on root: SCNNode) {
        if root.childNode(withName: "htGQEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQEBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnDehumidifierMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQEDew(on root: SCNNode) {
        if root.childNode(withName: "htGQEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQEDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnDehumidifierMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGQEGrass(on root: SCNNode) {
        if root.childNode(withName: "htGQEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQEGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnDehumidifierMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGQEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGQEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQEButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnDehumidifierMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQEStone(on root: SCNNode) {
        if root.childNode(withName: "htGQEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQEStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnDehumidifierMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQESoil(on root: SCNNode) {
        if root.childNode(withName: "htGQESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBarnDehumidifierMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQECloth(on root: SCNNode) {
        if root.childNode(withName: "htGQECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBarnDehumidifierMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQEBase(on root: SCNNode) {
        if root.childNode(withName: "htGQEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQEBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBarnDehumidifierMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQEShadow(on root: SCNNode) {
        if root.childNode(withName: "htGQEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQEShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBarnDehumidifierMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnDehumidifierMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
