import SceneKit
import UIKit

/// Soft HT SoftBrickWalkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBrickWalkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDswBlooms(on: root)
        addDswStems(on: root)
        addDswLeaves(on: root)
        addDswBees(on: root)
        addDswDew(on: root)
        addDswGrass(on: root)
        addDswButterfly(on: root)
        addDswStone(on: root)
        addDswSoil(on: root)
        addDswCloth(on: root)
        addDswBase(on: root)
        addDswShadow(on: root)
        polishSoftBrickWalkMossCrestMaterials(on: root)
    }

    private static func addDswBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDswBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDswBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBrickWalkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDswStems(on root: SCNNode) {
        if root.childNode(withName: "htDswStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDswStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBrickWalkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDswLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDswLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDswLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBrickWalkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDswBees(on root: SCNNode) {
        if root.childNode(withName: "htDswBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDswBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBrickWalkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDswDew(on root: SCNNode) {
        if root.childNode(withName: "htDswDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDswDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBrickWalkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDswGrass(on root: SCNNode) {
        if root.childNode(withName: "htDswGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDswGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBrickWalkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDswButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDswButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDswButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBrickWalkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDswStone(on root: SCNNode) {
        if root.childNode(withName: "htDswStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDswStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBrickWalkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDswSoil(on root: SCNNode) {
        if root.childNode(withName: "htDswSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDswSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBrickWalkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDswCloth(on root: SCNNode) {
        if root.childNode(withName: "htDswCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDswCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBrickWalkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDswBase(on root: SCNNode) {
        if root.childNode(withName: "htDswBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDswBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBrickWalkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDswShadow(on root: SCNNode) {
        if root.childNode(withName: "htDswShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDswShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBrickWalkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBrickWalkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
