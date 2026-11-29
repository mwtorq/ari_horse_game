import SceneKit
import UIKit

/// Soft HT SoftGayfeatherSpikeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGayfeatherSpikeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGscBlooms(on: root)
        addGscStems(on: root)
        addGscLeaves(on: root)
        addGscBees(on: root)
        addGscDew(on: root)
        addGscGrass(on: root)
        addGscButterfly(on: root)
        addGscStone(on: root)
        addGscSoil(on: root)
        addGscCloth(on: root)
        addGscBase(on: root)
        addGscShadow(on: root)
        polishSoftGayfeatherSpikeCrestMaterials(on: root)
    }

    private static func addGscBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGscBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGscBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGayfeatherSpikeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGscStems(on root: SCNNode) {
        if root.childNode(withName: "htGscStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGscStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGayfeatherSpikeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGscLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGscLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGscLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGayfeatherSpikeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGscBees(on root: SCNNode) {
        if root.childNode(withName: "htGscBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGscBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGayfeatherSpikeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGscDew(on root: SCNNode) {
        if root.childNode(withName: "htGscDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGscDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGayfeatherSpikeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGscGrass(on root: SCNNode) {
        if root.childNode(withName: "htGscGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGscGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGayfeatherSpikeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGscButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGscButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGscButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGayfeatherSpikeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGscStone(on root: SCNNode) {
        if root.childNode(withName: "htGscStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGscStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGayfeatherSpikeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGscSoil(on root: SCNNode) {
        if root.childNode(withName: "htGscSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGscSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGayfeatherSpikeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGscCloth(on root: SCNNode) {
        if root.childNode(withName: "htGscCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGscCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGayfeatherSpikeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGscBase(on root: SCNNode) {
        if root.childNode(withName: "htGscBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGscBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGayfeatherSpikeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGscShadow(on root: SCNNode) {
        if root.childNode(withName: "htGscShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGscShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGayfeatherSpikeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGayfeatherSpikeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
