import SceneKit
import UIKit

/// Soft HT SoftEyeGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEyeGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKEVBlooms(on: root)
        addKEVStems(on: root)
        addKEVLeaves(on: root)
        addKEVBees(on: root)
        addKEVDew(on: root)
        addKEVGrass(on: root)
        addKEVButterfly(on: root)
        addKEVStone(on: root)
        addKEVSoil(on: root)
        addKEVCloth(on: root)
        addKEVBase(on: root)
        addKEVShadow(on: root)
        polishSoftEyeGreenBarnMossCrestMaterials(on: root)
    }

    private static func addKEVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKEVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEVBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softEyeGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEVStems(on root: SCNNode) {
        if root.childNode(withName: "htKEVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEVStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softEyeGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKEVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKEVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEVLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softEyeGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKEVBees(on root: SCNNode) {
        if root.childNode(withName: "htKEVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEVBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softEyeGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEVDew(on root: SCNNode) {
        if root.childNode(withName: "htKEVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEVDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softEyeGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKEVGrass(on root: SCNNode) {
        if root.childNode(withName: "htKEVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEVGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softEyeGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKEVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKEVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEVButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softEyeGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEVStone(on root: SCNNode) {
        if root.childNode(withName: "htKEVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEVStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softEyeGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKEVSoil(on root: SCNNode) {
        if root.childNode(withName: "htKEVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEVSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEyeGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEVCloth(on root: SCNNode) {
        if root.childNode(withName: "htKEVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEVCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEyeGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEVBase(on root: SCNNode) {
        if root.childNode(withName: "htKEVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEVBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEyeGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEVShadow(on root: SCNNode) {
        if root.childNode(withName: "htKEVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEVShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEyeGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEyeGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
