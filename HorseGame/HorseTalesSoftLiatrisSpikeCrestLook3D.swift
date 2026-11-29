import SceneKit
import UIKit

/// Soft HT SoftLiatrisSpikeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLiatrisSpikeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLscBlooms(on: root)
        addLscStems(on: root)
        addLscLeaves(on: root)
        addLscBees(on: root)
        addLscDew(on: root)
        addLscGrass(on: root)
        addLscButterfly(on: root)
        addLscStone(on: root)
        addLscSoil(on: root)
        addLscCloth(on: root)
        addLscBase(on: root)
        addLscShadow(on: root)
        polishSoftLiatrisSpikeCrestMaterials(on: root)
    }

    private static func addLscBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLscBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLscBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLiatrisSpikeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLscStems(on root: SCNNode) {
        if root.childNode(withName: "htLscStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLscStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLiatrisSpikeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLscLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLscLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLscLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLiatrisSpikeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLscBees(on root: SCNNode) {
        if root.childNode(withName: "htLscBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLscBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLiatrisSpikeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLscDew(on root: SCNNode) {
        if root.childNode(withName: "htLscDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLscDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLiatrisSpikeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLscGrass(on root: SCNNode) {
        if root.childNode(withName: "htLscGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLscGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLiatrisSpikeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLscButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLscButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLscButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLiatrisSpikeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLscStone(on root: SCNNode) {
        if root.childNode(withName: "htLscStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLscStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLiatrisSpikeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLscSoil(on root: SCNNode) {
        if root.childNode(withName: "htLscSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLscSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLiatrisSpikeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLscCloth(on root: SCNNode) {
        if root.childNode(withName: "htLscCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLscCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLiatrisSpikeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLscBase(on root: SCNNode) {
        if root.childNode(withName: "htLscBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLscBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLiatrisSpikeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLscShadow(on root: SCNNode) {
        if root.childNode(withName: "htLscShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLscShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLiatrisSpikeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLiatrisSpikeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
