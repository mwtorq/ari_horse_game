import SceneKit
import UIKit

/// Soft HT SoftSpeedNutAssortMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpeedNutAssortMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addESWBlooms(on: root)
        addESWStems(on: root)
        addESWLeaves(on: root)
        addESWBees(on: root)
        addESWDew(on: root)
        addESWGrass(on: root)
        addESWButterfly(on: root)
        addESWStone(on: root)
        addESWSoil(on: root)
        addESWCloth(on: root)
        addESWBase(on: root)
        addESWShadow(on: root)
        polishSoftSpeedNutAssortMossCrestMaterials(on: root)
    }

    private static func addESWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htESWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpeedNutAssortMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESWStems(on root: SCNNode) {
        if root.childNode(withName: "htESWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpeedNutAssortMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htESWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpeedNutAssortMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addESWBees(on root: SCNNode) {
        if root.childNode(withName: "htESWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpeedNutAssortMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESWDew(on root: SCNNode) {
        if root.childNode(withName: "htESWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpeedNutAssortMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addESWGrass(on root: SCNNode) {
        if root.childNode(withName: "htESWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpeedNutAssortMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addESWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htESWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpeedNutAssortMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESWStone(on root: SCNNode) {
        if root.childNode(withName: "htESWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpeedNutAssortMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESWSoil(on root: SCNNode) {
        if root.childNode(withName: "htESWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpeedNutAssortMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESWCloth(on root: SCNNode) {
        if root.childNode(withName: "htESWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpeedNutAssortMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESWBase(on root: SCNNode) {
        if root.childNode(withName: "htESWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpeedNutAssortMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESWShadow(on root: SCNNode) {
        if root.childNode(withName: "htESWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpeedNutAssortMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpeedNutAssortMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
