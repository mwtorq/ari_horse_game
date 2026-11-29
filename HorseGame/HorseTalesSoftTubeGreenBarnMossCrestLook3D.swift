import SceneKit
import UIKit

/// Soft HT SoftTubeGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTubeGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJRHBlooms(on: root)
        addJRHStems(on: root)
        addJRHLeaves(on: root)
        addJRHBees(on: root)
        addJRHDew(on: root)
        addJRHGrass(on: root)
        addJRHButterfly(on: root)
        addJRHStone(on: root)
        addJRHSoil(on: root)
        addJRHCloth(on: root)
        addJRHBase(on: root)
        addJRHShadow(on: root)
        polishSoftTubeGreenBarnMossCrestMaterials(on: root)
    }

    private static func addJRHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJRHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRHBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTubeGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRHStems(on root: SCNNode) {
        if root.childNode(withName: "htJRHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRHStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTubeGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJRHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRHLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTubeGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJRHBees(on root: SCNNode) {
        if root.childNode(withName: "htJRHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRHBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTubeGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRHDew(on root: SCNNode) {
        if root.childNode(withName: "htJRHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRHDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTubeGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJRHGrass(on root: SCNNode) {
        if root.childNode(withName: "htJRHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRHGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTubeGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJRHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJRHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRHButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTubeGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRHStone(on root: SCNNode) {
        if root.childNode(withName: "htJRHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRHStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTubeGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRHSoil(on root: SCNNode) {
        if root.childNode(withName: "htJRHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRHSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTubeGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRHCloth(on root: SCNNode) {
        if root.childNode(withName: "htJRHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRHCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTubeGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRHBase(on root: SCNNode) {
        if root.childNode(withName: "htJRHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRHBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTubeGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRHShadow(on root: SCNNode) {
        if root.childNode(withName: "htJRHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRHShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTubeGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTubeGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
