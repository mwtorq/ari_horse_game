import SceneKit
import UIKit

/// Soft HT SoftUNutAssortMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftUNutAssortMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addESVBlooms(on: root)
        addESVStems(on: root)
        addESVLeaves(on: root)
        addESVBees(on: root)
        addESVDew(on: root)
        addESVGrass(on: root)
        addESVButterfly(on: root)
        addESVStone(on: root)
        addESVSoil(on: root)
        addESVCloth(on: root)
        addESVBase(on: root)
        addESVShadow(on: root)
        polishSoftUNutAssortMossCrestMaterials(on: root)
    }

    private static func addESVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htESVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESVBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softUNutAssortMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESVStems(on root: SCNNode) {
        if root.childNode(withName: "htESVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESVStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softUNutAssortMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htESVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESVLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softUNutAssortMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addESVBees(on root: SCNNode) {
        if root.childNode(withName: "htESVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESVBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softUNutAssortMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESVDew(on root: SCNNode) {
        if root.childNode(withName: "htESVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESVDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softUNutAssortMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addESVGrass(on root: SCNNode) {
        if root.childNode(withName: "htESVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESVGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softUNutAssortMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addESVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htESVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESVButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softUNutAssortMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESVStone(on root: SCNNode) {
        if root.childNode(withName: "htESVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESVStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softUNutAssortMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESVSoil(on root: SCNNode) {
        if root.childNode(withName: "htESVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESVSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softUNutAssortMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESVCloth(on root: SCNNode) {
        if root.childNode(withName: "htESVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESVCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softUNutAssortMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESVBase(on root: SCNNode) {
        if root.childNode(withName: "htESVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESVBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softUNutAssortMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESVShadow(on root: SCNNode) {
        if root.childNode(withName: "htESVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESVShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softUNutAssortMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftUNutAssortMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
