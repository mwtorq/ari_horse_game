import SceneKit
import UIKit

/// Soft HT SoftEchinaceaHerbCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEchinaceaHerbCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEciBlooms(on: root)
        addEciStems(on: root)
        addEciLeaves(on: root)
        addEciBees(on: root)
        addEciDew(on: root)
        addEciGrass(on: root)
        addEciButterfly(on: root)
        addEciStone(on: root)
        addEciSoil(on: root)
        addEciCloth(on: root)
        addEciBase(on: root)
        addEciShadow(on: root)
        polishSoftEchinaceaHerbCrestMaterials(on: root)
    }

    private static func addEciBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEciBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEciBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softEchinaceaHerbCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEciStems(on root: SCNNode) {
        if root.childNode(withName: "htEciStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEciStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softEchinaceaHerbCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEciLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEciLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEciLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softEchinaceaHerbCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEciBees(on root: SCNNode) {
        if root.childNode(withName: "htEciBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEciBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softEchinaceaHerbCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEciDew(on root: SCNNode) {
        if root.childNode(withName: "htEciDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEciDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softEchinaceaHerbCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEciGrass(on root: SCNNode) {
        if root.childNode(withName: "htEciGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEciGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softEchinaceaHerbCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEciButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEciButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEciButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softEchinaceaHerbCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEciStone(on root: SCNNode) {
        if root.childNode(withName: "htEciStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEciStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softEchinaceaHerbCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEciSoil(on root: SCNNode) {
        if root.childNode(withName: "htEciSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEciSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEchinaceaHerbCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEciCloth(on root: SCNNode) {
        if root.childNode(withName: "htEciCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEciCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEchinaceaHerbCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEciBase(on root: SCNNode) {
        if root.childNode(withName: "htEciBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEciBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEchinaceaHerbCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEciShadow(on root: SCNNode) {
        if root.childNode(withName: "htEciShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEciShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEchinaceaHerbCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEchinaceaHerbCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
