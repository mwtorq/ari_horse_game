import SceneKit
import UIKit

/// Soft HT SoftShieldGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShieldGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJOVBlooms(on: root)
        addJOVStems(on: root)
        addJOVLeaves(on: root)
        addJOVBees(on: root)
        addJOVDew(on: root)
        addJOVGrass(on: root)
        addJOVButterfly(on: root)
        addJOVStone(on: root)
        addJOVSoil(on: root)
        addJOVCloth(on: root)
        addJOVBase(on: root)
        addJOVShadow(on: root)
        polishSoftShieldGreenBarnMossCrestMaterials(on: root)
    }

    private static func addJOVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJOVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOVBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softShieldGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOVStems(on root: SCNNode) {
        if root.childNode(withName: "htJOVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOVStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softShieldGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJOVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOVLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softShieldGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJOVBees(on root: SCNNode) {
        if root.childNode(withName: "htJOVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOVBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softShieldGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOVDew(on root: SCNNode) {
        if root.childNode(withName: "htJOVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOVDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softShieldGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJOVGrass(on root: SCNNode) {
        if root.childNode(withName: "htJOVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOVGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softShieldGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJOVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJOVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOVButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softShieldGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOVStone(on root: SCNNode) {
        if root.childNode(withName: "htJOVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOVStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softShieldGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOVSoil(on root: SCNNode) {
        if root.childNode(withName: "htJOVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOVSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShieldGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOVCloth(on root: SCNNode) {
        if root.childNode(withName: "htJOVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOVCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShieldGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOVBase(on root: SCNNode) {
        if root.childNode(withName: "htJOVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOVBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShieldGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOVShadow(on root: SCNNode) {
        if root.childNode(withName: "htJOVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOVShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShieldGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShieldGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
