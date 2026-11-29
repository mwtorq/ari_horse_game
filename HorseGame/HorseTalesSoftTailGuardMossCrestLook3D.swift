import SceneKit
import UIKit

/// Soft HT SoftTailGuardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTailGuardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAUHBlooms(on: root)
        addAUHStems(on: root)
        addAUHLeaves(on: root)
        addAUHBees(on: root)
        addAUHDew(on: root)
        addAUHGrass(on: root)
        addAUHButterfly(on: root)
        addAUHStone(on: root)
        addAUHSoil(on: root)
        addAUHCloth(on: root)
        addAUHBase(on: root)
        addAUHShadow(on: root)
        polishSoftTailGuardMossCrestMaterials(on: root)
    }

    private static func addAUHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAUHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUHBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTailGuardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUHStems(on root: SCNNode) {
        if root.childNode(withName: "htAUHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUHStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTailGuardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAUHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUHLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTailGuardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAUHBees(on root: SCNNode) {
        if root.childNode(withName: "htAUHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUHBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTailGuardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUHDew(on root: SCNNode) {
        if root.childNode(withName: "htAUHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUHDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTailGuardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAUHGrass(on root: SCNNode) {
        if root.childNode(withName: "htAUHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUHGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTailGuardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAUHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAUHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUHButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTailGuardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUHStone(on root: SCNNode) {
        if root.childNode(withName: "htAUHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUHStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTailGuardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUHSoil(on root: SCNNode) {
        if root.childNode(withName: "htAUHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUHSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTailGuardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUHCloth(on root: SCNNode) {
        if root.childNode(withName: "htAUHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUHCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTailGuardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUHBase(on root: SCNNode) {
        if root.childNode(withName: "htAUHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUHBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTailGuardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUHShadow(on root: SCNNode) {
        if root.childNode(withName: "htAUHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUHShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTailGuardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTailGuardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
