import SceneKit
import UIKit

/// Soft HT SoftColdSterileBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftColdSterileBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGFVBlooms(on: root)
        addGFVStems(on: root)
        addGFVLeaves(on: root)
        addGFVBees(on: root)
        addGFVDew(on: root)
        addGFVGrass(on: root)
        addGFVButterfly(on: root)
        addGFVStone(on: root)
        addGFVSoil(on: root)
        addGFVCloth(on: root)
        addGFVBase(on: root)
        addGFVShadow(on: root)
        polishSoftColdSterileBarnMossCrestMaterials(on: root)
    }

    private static func addGFVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGFVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFVBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softColdSterileBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFVStems(on root: SCNNode) {
        if root.childNode(withName: "htGFVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFVStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softColdSterileBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGFVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFVLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softColdSterileBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGFVBees(on root: SCNNode) {
        if root.childNode(withName: "htGFVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFVBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softColdSterileBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFVDew(on root: SCNNode) {
        if root.childNode(withName: "htGFVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFVDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softColdSterileBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGFVGrass(on root: SCNNode) {
        if root.childNode(withName: "htGFVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFVGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softColdSterileBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGFVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGFVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFVButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softColdSterileBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFVStone(on root: SCNNode) {
        if root.childNode(withName: "htGFVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFVStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softColdSterileBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFVSoil(on root: SCNNode) {
        if root.childNode(withName: "htGFVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFVSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softColdSterileBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFVCloth(on root: SCNNode) {
        if root.childNode(withName: "htGFVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFVCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softColdSterileBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFVBase(on root: SCNNode) {
        if root.childNode(withName: "htGFVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFVBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softColdSterileBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFVShadow(on root: SCNNode) {
        if root.childNode(withName: "htGFVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFVShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softColdSterileBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftColdSterileBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
