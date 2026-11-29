import SceneKit
import UIKit

/// Soft HT SoftNeckBraceRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeckBraceRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGNQBlooms(on: root)
        addGNQStems(on: root)
        addGNQLeaves(on: root)
        addGNQBees(on: root)
        addGNQDew(on: root)
        addGNQGrass(on: root)
        addGNQButterfly(on: root)
        addGNQStone(on: root)
        addGNQSoil(on: root)
        addGNQCloth(on: root)
        addGNQBase(on: root)
        addGNQShadow(on: root)
        polishSoftNeckBraceRaceMossCrestMaterials(on: root)
    }

    private static func addGNQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGNQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeckBraceRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNQStems(on root: SCNNode) {
        if root.childNode(withName: "htGNQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeckBraceRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGNQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeckBraceRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGNQBees(on root: SCNNode) {
        if root.childNode(withName: "htGNQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeckBraceRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNQDew(on root: SCNNode) {
        if root.childNode(withName: "htGNQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeckBraceRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGNQGrass(on root: SCNNode) {
        if root.childNode(withName: "htGNQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeckBraceRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGNQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGNQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeckBraceRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNQStone(on root: SCNNode) {
        if root.childNode(withName: "htGNQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeckBraceRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNQSoil(on root: SCNNode) {
        if root.childNode(withName: "htGNQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNeckBraceRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNQCloth(on root: SCNNode) {
        if root.childNode(withName: "htGNQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNeckBraceRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNQBase(on root: SCNNode) {
        if root.childNode(withName: "htGNQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNeckBraceRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNQShadow(on root: SCNNode) {
        if root.childNode(withName: "htGNQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNeckBraceRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeckBraceRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
