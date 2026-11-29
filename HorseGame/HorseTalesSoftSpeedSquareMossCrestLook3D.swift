import SceneKit
import UIKit

/// Soft HT SoftSpeedSquareMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpeedSquareMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCYWBlooms(on: root)
        addCYWStems(on: root)
        addCYWLeaves(on: root)
        addCYWBees(on: root)
        addCYWDew(on: root)
        addCYWGrass(on: root)
        addCYWButterfly(on: root)
        addCYWStone(on: root)
        addCYWSoil(on: root)
        addCYWCloth(on: root)
        addCYWBase(on: root)
        addCYWShadow(on: root)
        polishSoftSpeedSquareMossCrestMaterials(on: root)
    }

    private static func addCYWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCYWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYWBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpeedSquareMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYWStems(on root: SCNNode) {
        if root.childNode(withName: "htCYWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYWStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpeedSquareMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCYWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYWLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpeedSquareMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCYWBees(on root: SCNNode) {
        if root.childNode(withName: "htCYWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYWBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpeedSquareMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYWDew(on root: SCNNode) {
        if root.childNode(withName: "htCYWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYWDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpeedSquareMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCYWGrass(on root: SCNNode) {
        if root.childNode(withName: "htCYWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYWGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpeedSquareMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCYWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCYWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYWButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpeedSquareMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYWStone(on root: SCNNode) {
        if root.childNode(withName: "htCYWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYWStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpeedSquareMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYWSoil(on root: SCNNode) {
        if root.childNode(withName: "htCYWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYWSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpeedSquareMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYWCloth(on root: SCNNode) {
        if root.childNode(withName: "htCYWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYWCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpeedSquareMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYWBase(on root: SCNNode) {
        if root.childNode(withName: "htCYWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYWBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpeedSquareMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYWShadow(on root: SCNNode) {
        if root.childNode(withName: "htCYWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYWShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpeedSquareMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpeedSquareMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
