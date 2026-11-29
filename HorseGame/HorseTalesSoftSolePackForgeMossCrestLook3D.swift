import SceneKit
import UIKit

/// Soft HT SoftSolePackForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSolePackForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFAYBlooms(on: root)
        addFAYStems(on: root)
        addFAYLeaves(on: root)
        addFAYBees(on: root)
        addFAYDew(on: root)
        addFAYGrass(on: root)
        addFAYButterfly(on: root)
        addFAYStone(on: root)
        addFAYSoil(on: root)
        addFAYCloth(on: root)
        addFAYBase(on: root)
        addFAYShadow(on: root)
        polishSoftSolePackForgeMossCrestMaterials(on: root)
    }

    private static func addFAYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFAYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSolePackForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAYStems(on root: SCNNode) {
        if root.childNode(withName: "htFAYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSolePackForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFAYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFAYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSolePackForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFAYBees(on root: SCNNode) {
        if root.childNode(withName: "htFAYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSolePackForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAYDew(on root: SCNNode) {
        if root.childNode(withName: "htFAYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSolePackForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFAYGrass(on root: SCNNode) {
        if root.childNode(withName: "htFAYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSolePackForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFAYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFAYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSolePackForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAYStone(on root: SCNNode) {
        if root.childNode(withName: "htFAYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSolePackForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFAYSoil(on root: SCNNode) {
        if root.childNode(withName: "htFAYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSolePackForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAYCloth(on root: SCNNode) {
        if root.childNode(withName: "htFAYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSolePackForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAYBase(on root: SCNNode) {
        if root.childNode(withName: "htFAYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSolePackForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAYShadow(on root: SCNNode) {
        if root.childNode(withName: "htFAYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSolePackForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSolePackForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
