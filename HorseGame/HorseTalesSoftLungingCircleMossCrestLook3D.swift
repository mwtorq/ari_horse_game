import SceneKit
import UIKit

/// Soft HT SoftLungingCircleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLungingCircleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYquBlooms(on: root)
        addYquStems(on: root)
        addYquLeaves(on: root)
        addYquBees(on: root)
        addYquDew(on: root)
        addYquGrass(on: root)
        addYquButterfly(on: root)
        addYquStone(on: root)
        addYquSoil(on: root)
        addYquCloth(on: root)
        addYquBase(on: root)
        addYquShadow(on: root)
        polishSoftLungingCircleMossCrestMaterials(on: root)
    }

    private static func addYquBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYquBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYquBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softLungingCircleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYquStems(on root: SCNNode) {
        if root.childNode(withName: "htYquStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYquStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softLungingCircleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYquLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYquLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYquLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softLungingCircleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYquBees(on root: SCNNode) {
        if root.childNode(withName: "htYquBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYquBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softLungingCircleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYquDew(on root: SCNNode) {
        if root.childNode(withName: "htYquDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYquDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softLungingCircleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYquGrass(on root: SCNNode) {
        if root.childNode(withName: "htYquGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYquGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softLungingCircleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYquButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYquButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYquButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softLungingCircleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYquStone(on root: SCNNode) {
        if root.childNode(withName: "htYquStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYquStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softLungingCircleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYquSoil(on root: SCNNode) {
        if root.childNode(withName: "htYquSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYquSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLungingCircleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYquCloth(on root: SCNNode) {
        if root.childNode(withName: "htYquCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYquCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLungingCircleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYquBase(on root: SCNNode) {
        if root.childNode(withName: "htYquBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYquBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLungingCircleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYquShadow(on root: SCNNode) {
        if root.childNode(withName: "htYquShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYquShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLungingCircleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLungingCircleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
