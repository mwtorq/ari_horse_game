import SceneKit
import UIKit

/// Soft HT SoftVotiveCupMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVotiveCupMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDWPBlooms(on: root)
        addDWPStems(on: root)
        addDWPLeaves(on: root)
        addDWPBees(on: root)
        addDWPDew(on: root)
        addDWPGrass(on: root)
        addDWPButterfly(on: root)
        addDWPStone(on: root)
        addDWPSoil(on: root)
        addDWPCloth(on: root)
        addDWPBase(on: root)
        addDWPShadow(on: root)
        polishSoftVotiveCupMossCrestMaterials(on: root)
    }

    private static func addDWPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDWPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWPBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softVotiveCupMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWPStems(on root: SCNNode) {
        if root.childNode(withName: "htDWPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWPStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softVotiveCupMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDWPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWPLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softVotiveCupMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDWPBees(on root: SCNNode) {
        if root.childNode(withName: "htDWPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWPBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softVotiveCupMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWPDew(on root: SCNNode) {
        if root.childNode(withName: "htDWPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWPDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softVotiveCupMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDWPGrass(on root: SCNNode) {
        if root.childNode(withName: "htDWPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWPGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softVotiveCupMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDWPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDWPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWPButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softVotiveCupMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWPStone(on root: SCNNode) {
        if root.childNode(withName: "htDWPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWPStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softVotiveCupMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWPSoil(on root: SCNNode) {
        if root.childNode(withName: "htDWPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWPSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVotiveCupMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWPCloth(on root: SCNNode) {
        if root.childNode(withName: "htDWPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWPCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVotiveCupMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWPBase(on root: SCNNode) {
        if root.childNode(withName: "htDWPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWPBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVotiveCupMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWPShadow(on root: SCNNode) {
        if root.childNode(withName: "htDWPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWPShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVotiveCupMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVotiveCupMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
