import SceneKit
import UIKit

/// Soft HT SoftSerpentineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSerpentineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNouBlooms(on: root)
        addNouStems(on: root)
        addNouLeaves(on: root)
        addNouBees(on: root)
        addNouDew(on: root)
        addNouGrass(on: root)
        addNouButterfly(on: root)
        addNouStone(on: root)
        addNouSoil(on: root)
        addNouCloth(on: root)
        addNouBase(on: root)
        addNouShadow(on: root)
        polishSoftSerpentineMossCrestMaterials(on: root)
    }

    private static func addNouBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNouBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNouBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSerpentineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNouStems(on root: SCNNode) {
        if root.childNode(withName: "htNouStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNouStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSerpentineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNouLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNouLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNouLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSerpentineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNouBees(on root: SCNNode) {
        if root.childNode(withName: "htNouBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNouBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSerpentineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNouDew(on root: SCNNode) {
        if root.childNode(withName: "htNouDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNouDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSerpentineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNouGrass(on root: SCNNode) {
        if root.childNode(withName: "htNouGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNouGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSerpentineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNouButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNouButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNouButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSerpentineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNouStone(on root: SCNNode) {
        if root.childNode(withName: "htNouStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNouStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSerpentineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNouSoil(on root: SCNNode) {
        if root.childNode(withName: "htNouSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNouSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSerpentineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNouCloth(on root: SCNNode) {
        if root.childNode(withName: "htNouCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNouCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSerpentineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNouBase(on root: SCNNode) {
        if root.childNode(withName: "htNouBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNouBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSerpentineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNouShadow(on root: SCNNode) {
        if root.childNode(withName: "htNouShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNouShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSerpentineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSerpentineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
