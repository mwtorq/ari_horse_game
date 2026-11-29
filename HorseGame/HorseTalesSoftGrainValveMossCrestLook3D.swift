import SceneKit
import UIKit

/// Soft HT SoftGrainValveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainValveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGUFBlooms(on: root)
        addGUFStems(on: root)
        addGUFLeaves(on: root)
        addGUFBees(on: root)
        addGUFDew(on: root)
        addGUFGrass(on: root)
        addGUFButterfly(on: root)
        addGUFStone(on: root)
        addGUFSoil(on: root)
        addGUFCloth(on: root)
        addGUFBase(on: root)
        addGUFShadow(on: root)
        polishSoftGrainValveMossCrestMaterials(on: root)
    }

    private static func addGUFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGUFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUFBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainValveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUFStems(on root: SCNNode) {
        if root.childNode(withName: "htGUFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUFStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainValveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGUFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUFLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainValveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGUFBees(on root: SCNNode) {
        if root.childNode(withName: "htGUFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUFBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainValveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUFDew(on root: SCNNode) {
        if root.childNode(withName: "htGUFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUFDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainValveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGUFGrass(on root: SCNNode) {
        if root.childNode(withName: "htGUFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUFGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainValveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGUFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGUFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUFButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainValveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUFStone(on root: SCNNode) {
        if root.childNode(withName: "htGUFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUFStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainValveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUFSoil(on root: SCNNode) {
        if root.childNode(withName: "htGUFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUFSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGrainValveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUFCloth(on root: SCNNode) {
        if root.childNode(withName: "htGUFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUFCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGrainValveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUFBase(on root: SCNNode) {
        if root.childNode(withName: "htGUFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUFBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGrainValveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUFShadow(on root: SCNNode) {
        if root.childNode(withName: "htGUFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUFShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGrainValveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainValveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
