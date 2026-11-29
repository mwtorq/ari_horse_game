import SceneKit
import UIKit

/// Soft HT SoftIronweedSpikeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIronweedSpikeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIscBlooms(on: root)
        addIscStems(on: root)
        addIscLeaves(on: root)
        addIscBees(on: root)
        addIscDew(on: root)
        addIscGrass(on: root)
        addIscButterfly(on: root)
        addIscStone(on: root)
        addIscSoil(on: root)
        addIscCloth(on: root)
        addIscBase(on: root)
        addIscShadow(on: root)
        polishSoftIronweedSpikeCrestMaterials(on: root)
    }

    private static func addIscBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIscBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIscBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softIronweedSpikeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIscStems(on root: SCNNode) {
        if root.childNode(withName: "htIscStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIscStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softIronweedSpikeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIscLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIscLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIscLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softIronweedSpikeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIscBees(on root: SCNNode) {
        if root.childNode(withName: "htIscBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIscBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softIronweedSpikeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIscDew(on root: SCNNode) {
        if root.childNode(withName: "htIscDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIscDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softIronweedSpikeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIscGrass(on root: SCNNode) {
        if root.childNode(withName: "htIscGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIscGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softIronweedSpikeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIscButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIscButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIscButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softIronweedSpikeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIscStone(on root: SCNNode) {
        if root.childNode(withName: "htIscStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIscStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softIronweedSpikeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIscSoil(on root: SCNNode) {
        if root.childNode(withName: "htIscSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIscSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIronweedSpikeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIscCloth(on root: SCNNode) {
        if root.childNode(withName: "htIscCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIscCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIronweedSpikeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIscBase(on root: SCNNode) {
        if root.childNode(withName: "htIscBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIscBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIronweedSpikeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIscShadow(on root: SCNNode) {
        if root.childNode(withName: "htIscShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIscShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIronweedSpikeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIronweedSpikeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
