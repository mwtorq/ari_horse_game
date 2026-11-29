import SceneKit
import UIKit

/// Soft HT SoftLightningBugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLightningBugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDhuBlooms(on: root)
        addDhuStems(on: root)
        addDhuLeaves(on: root)
        addDhuBees(on: root)
        addDhuDew(on: root)
        addDhuGrass(on: root)
        addDhuButterfly(on: root)
        addDhuStone(on: root)
        addDhuSoil(on: root)
        addDhuCloth(on: root)
        addDhuBase(on: root)
        addDhuShadow(on: root)
        polishSoftLightningBugMossCrestMaterials(on: root)
    }

    private static func addDhuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDhuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDhuBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softLightningBugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDhuStems(on root: SCNNode) {
        if root.childNode(withName: "htDhuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDhuStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softLightningBugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDhuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDhuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDhuLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softLightningBugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDhuBees(on root: SCNNode) {
        if root.childNode(withName: "htDhuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDhuBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softLightningBugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDhuDew(on root: SCNNode) {
        if root.childNode(withName: "htDhuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDhuDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softLightningBugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDhuGrass(on root: SCNNode) {
        if root.childNode(withName: "htDhuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDhuGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softLightningBugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDhuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDhuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDhuButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softLightningBugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDhuStone(on root: SCNNode) {
        if root.childNode(withName: "htDhuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDhuStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softLightningBugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDhuSoil(on root: SCNNode) {
        if root.childNode(withName: "htDhuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDhuSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLightningBugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDhuCloth(on root: SCNNode) {
        if root.childNode(withName: "htDhuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDhuCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLightningBugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDhuBase(on root: SCNNode) {
        if root.childNode(withName: "htDhuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDhuBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLightningBugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDhuShadow(on root: SCNNode) {
        if root.childNode(withName: "htDhuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDhuShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLightningBugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLightningBugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
