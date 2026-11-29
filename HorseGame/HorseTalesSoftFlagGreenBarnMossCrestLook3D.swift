import SceneKit
import UIKit

/// Soft HT SoftFlagGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlagGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIWJBlooms(on: root)
        addIWJStems(on: root)
        addIWJLeaves(on: root)
        addIWJBees(on: root)
        addIWJDew(on: root)
        addIWJGrass(on: root)
        addIWJButterfly(on: root)
        addIWJStone(on: root)
        addIWJSoil(on: root)
        addIWJCloth(on: root)
        addIWJBase(on: root)
        addIWJShadow(on: root)
        polishSoftFlagGreenBarnMossCrestMaterials(on: root)
    }

    private static func addIWJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIWJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWJBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlagGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWJStems(on root: SCNNode) {
        if root.childNode(withName: "htIWJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWJStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlagGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIWJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWJLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlagGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIWJBees(on root: SCNNode) {
        if root.childNode(withName: "htIWJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWJBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlagGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWJDew(on root: SCNNode) {
        if root.childNode(withName: "htIWJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWJDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlagGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIWJGrass(on root: SCNNode) {
        if root.childNode(withName: "htIWJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWJGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlagGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIWJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIWJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWJButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlagGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWJStone(on root: SCNNode) {
        if root.childNode(withName: "htIWJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWJStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlagGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWJSoil(on root: SCNNode) {
        if root.childNode(withName: "htIWJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWJSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlagGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWJCloth(on root: SCNNode) {
        if root.childNode(withName: "htIWJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWJCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlagGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWJBase(on root: SCNNode) {
        if root.childNode(withName: "htIWJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWJBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlagGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWJShadow(on root: SCNNode) {
        if root.childNode(withName: "htIWJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWJShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlagGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlagGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
