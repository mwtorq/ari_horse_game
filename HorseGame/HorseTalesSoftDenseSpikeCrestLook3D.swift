import SceneKit
import UIKit

/// Soft HT SoftDenseSpikeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDenseSpikeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDscBlooms(on: root)
        addDscStems(on: root)
        addDscLeaves(on: root)
        addDscBees(on: root)
        addDscDew(on: root)
        addDscGrass(on: root)
        addDscButterfly(on: root)
        addDscStone(on: root)
        addDscSoil(on: root)
        addDscCloth(on: root)
        addDscBase(on: root)
        addDscShadow(on: root)
        polishSoftDenseSpikeCrestMaterials(on: root)
    }

    private static func addDscBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDscBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDscBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDenseSpikeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDscStems(on root: SCNNode) {
        if root.childNode(withName: "htDscStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDscStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDenseSpikeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDscLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDscLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDscLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDenseSpikeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDscBees(on root: SCNNode) {
        if root.childNode(withName: "htDscBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDscBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDenseSpikeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDscDew(on root: SCNNode) {
        if root.childNode(withName: "htDscDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDscDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDenseSpikeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDscGrass(on root: SCNNode) {
        if root.childNode(withName: "htDscGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDscGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDenseSpikeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDscButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDscButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDscButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDenseSpikeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDscStone(on root: SCNNode) {
        if root.childNode(withName: "htDscStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDscStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDenseSpikeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDscSoil(on root: SCNNode) {
        if root.childNode(withName: "htDscSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDscSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDenseSpikeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDscCloth(on root: SCNNode) {
        if root.childNode(withName: "htDscCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDscCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDenseSpikeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDscBase(on root: SCNNode) {
        if root.childNode(withName: "htDscBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDscBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDenseSpikeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDscShadow(on root: SCNNode) {
        if root.childNode(withName: "htDscShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDscShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDenseSpikeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDenseSpikeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
