import SceneKit
import UIKit

/// Soft HT SoftRollGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJSNBlooms(on: root)
        addJSNStems(on: root)
        addJSNLeaves(on: root)
        addJSNBees(on: root)
        addJSNDew(on: root)
        addJSNGrass(on: root)
        addJSNButterfly(on: root)
        addJSNStone(on: root)
        addJSNSoil(on: root)
        addJSNCloth(on: root)
        addJSNBase(on: root)
        addJSNShadow(on: root)
        polishSoftRollGreenBarnMossCrestMaterials(on: root)
    }

    private static func addJSNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJSNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSNBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSNStems(on root: SCNNode) {
        if root.childNode(withName: "htJSNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSNStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJSNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSNLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJSNBees(on root: SCNNode) {
        if root.childNode(withName: "htJSNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSNBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSNDew(on root: SCNNode) {
        if root.childNode(withName: "htJSNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSNDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJSNGrass(on root: SCNNode) {
        if root.childNode(withName: "htJSNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSNGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJSNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJSNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSNButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSNStone(on root: SCNNode) {
        if root.childNode(withName: "htJSNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSNStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSNSoil(on root: SCNNode) {
        if root.childNode(withName: "htJSNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSNSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRollGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSNCloth(on root: SCNNode) {
        if root.childNode(withName: "htJSNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSNCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRollGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSNBase(on root: SCNNode) {
        if root.childNode(withName: "htJSNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSNBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRollGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSNShadow(on root: SCNNode) {
        if root.childNode(withName: "htJSNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSNShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRollGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
