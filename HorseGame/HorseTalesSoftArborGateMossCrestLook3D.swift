import SceneKit
import UIKit

/// Soft HT SoftArborGateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArborGateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAPWBlooms(on: root)
        addAPWStems(on: root)
        addAPWLeaves(on: root)
        addAPWBees(on: root)
        addAPWDew(on: root)
        addAPWGrass(on: root)
        addAPWButterfly(on: root)
        addAPWStone(on: root)
        addAPWSoil(on: root)
        addAPWCloth(on: root)
        addAPWBase(on: root)
        addAPWShadow(on: root)
        polishSoftArborGateMossCrestMaterials(on: root)
    }

    private static func addAPWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAPWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPWBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softArborGateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPWStems(on root: SCNNode) {
        if root.childNode(withName: "htAPWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPWStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softArborGateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAPWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPWLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softArborGateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAPWBees(on root: SCNNode) {
        if root.childNode(withName: "htAPWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPWBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softArborGateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPWDew(on root: SCNNode) {
        if root.childNode(withName: "htAPWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPWDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softArborGateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAPWGrass(on root: SCNNode) {
        if root.childNode(withName: "htAPWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPWGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softArborGateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAPWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAPWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPWButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softArborGateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPWStone(on root: SCNNode) {
        if root.childNode(withName: "htAPWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPWStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softArborGateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPWSoil(on root: SCNNode) {
        if root.childNode(withName: "htAPWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPWSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softArborGateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPWCloth(on root: SCNNode) {
        if root.childNode(withName: "htAPWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPWCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softArborGateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPWBase(on root: SCNNode) {
        if root.childNode(withName: "htAPWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPWBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softArborGateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPWShadow(on root: SCNNode) {
        if root.childNode(withName: "htAPWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPWShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softArborGateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArborGateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
