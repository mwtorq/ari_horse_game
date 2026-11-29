import SceneKit
import UIKit

/// Soft HT SoftSaddleDressageMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleDressageMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFJVBlooms(on: root)
        addFJVStems(on: root)
        addFJVLeaves(on: root)
        addFJVBees(on: root)
        addFJVDew(on: root)
        addFJVGrass(on: root)
        addFJVButterfly(on: root)
        addFJVStone(on: root)
        addFJVSoil(on: root)
        addFJVCloth(on: root)
        addFJVBase(on: root)
        addFJVShadow(on: root)
        polishSoftSaddleDressageMossCrestMaterials(on: root)
    }

    private static func addFJVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFJVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJVBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleDressageMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJVStems(on root: SCNNode) {
        if root.childNode(withName: "htFJVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJVStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleDressageMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFJVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJVLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleDressageMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFJVBees(on root: SCNNode) {
        if root.childNode(withName: "htFJVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJVBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleDressageMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJVDew(on root: SCNNode) {
        if root.childNode(withName: "htFJVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJVDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleDressageMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFJVGrass(on root: SCNNode) {
        if root.childNode(withName: "htFJVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJVGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleDressageMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFJVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFJVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJVButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleDressageMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJVStone(on root: SCNNode) {
        if root.childNode(withName: "htFJVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJVStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleDressageMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJVSoil(on root: SCNNode) {
        if root.childNode(withName: "htFJVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJVSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaddleDressageMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJVCloth(on root: SCNNode) {
        if root.childNode(withName: "htFJVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJVCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaddleDressageMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJVBase(on root: SCNNode) {
        if root.childNode(withName: "htFJVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJVBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaddleDressageMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJVShadow(on root: SCNNode) {
        if root.childNode(withName: "htFJVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJVShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaddleDressageMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleDressageMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
