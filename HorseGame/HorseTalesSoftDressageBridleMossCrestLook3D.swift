import SceneKit
import UIKit

/// Soft HT SoftDressageBridleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDressageBridleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFIPBlooms(on: root)
        addFIPStems(on: root)
        addFIPLeaves(on: root)
        addFIPBees(on: root)
        addFIPDew(on: root)
        addFIPGrass(on: root)
        addFIPButterfly(on: root)
        addFIPStone(on: root)
        addFIPSoil(on: root)
        addFIPCloth(on: root)
        addFIPBase(on: root)
        addFIPShadow(on: root)
        polishSoftDressageBridleMossCrestMaterials(on: root)
    }

    private static func addFIPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFIPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIPBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softDressageBridleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIPStems(on root: SCNNode) {
        if root.childNode(withName: "htFIPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIPStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softDressageBridleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFIPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFIPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIPLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softDressageBridleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFIPBees(on root: SCNNode) {
        if root.childNode(withName: "htFIPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIPBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softDressageBridleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIPDew(on root: SCNNode) {
        if root.childNode(withName: "htFIPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIPDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softDressageBridleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFIPGrass(on root: SCNNode) {
        if root.childNode(withName: "htFIPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIPGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softDressageBridleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFIPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFIPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIPButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softDressageBridleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIPStone(on root: SCNNode) {
        if root.childNode(withName: "htFIPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIPStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softDressageBridleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFIPSoil(on root: SCNNode) {
        if root.childNode(withName: "htFIPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIPSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDressageBridleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIPCloth(on root: SCNNode) {
        if root.childNode(withName: "htFIPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIPCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDressageBridleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIPBase(on root: SCNNode) {
        if root.childNode(withName: "htFIPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIPBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDressageBridleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIPShadow(on root: SCNNode) {
        if root.childNode(withName: "htFIPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIPShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDressageBridleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDressageBridleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
