import SceneKit
import UIKit

/// Soft HT SoftGirthDryMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGirthDryMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHWEBlooms(on: root)
        addHWEStems(on: root)
        addHWELeaves(on: root)
        addHWEBees(on: root)
        addHWEDew(on: root)
        addHWEGrass(on: root)
        addHWEButterfly(on: root)
        addHWEStone(on: root)
        addHWESoil(on: root)
        addHWECloth(on: root)
        addHWEBase(on: root)
        addHWEShadow(on: root)
        polishSoftGirthDryMossCrestMaterials(on: root)
    }

    private static func addHWEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHWEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWEBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGirthDryMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWEStems(on root: SCNNode) {
        if root.childNode(withName: "htHWEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWEStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGirthDryMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWELeaves(on root: SCNNode) {
        if root.childNode(withName: "htHWELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGirthDryMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHWEBees(on root: SCNNode) {
        if root.childNode(withName: "htHWEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWEBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGirthDryMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWEDew(on root: SCNNode) {
        if root.childNode(withName: "htHWEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWEDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGirthDryMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHWEGrass(on root: SCNNode) {
        if root.childNode(withName: "htHWEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWEGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGirthDryMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHWEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHWEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWEButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGirthDryMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWEStone(on root: SCNNode) {
        if root.childNode(withName: "htHWEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWEStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGirthDryMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWESoil(on root: SCNNode) {
        if root.childNode(withName: "htHWESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGirthDryMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWECloth(on root: SCNNode) {
        if root.childNode(withName: "htHWECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGirthDryMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWEBase(on root: SCNNode) {
        if root.childNode(withName: "htHWEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWEBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGirthDryMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWEShadow(on root: SCNNode) {
        if root.childNode(withName: "htHWEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWEShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGirthDryMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGirthDryMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
