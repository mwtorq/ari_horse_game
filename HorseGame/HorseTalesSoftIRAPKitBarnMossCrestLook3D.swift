import SceneKit
import UIKit

/// Soft HT SoftIRAPKitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIRAPKitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGHXBlooms(on: root)
        addGHXStems(on: root)
        addGHXLeaves(on: root)
        addGHXBees(on: root)
        addGHXDew(on: root)
        addGHXGrass(on: root)
        addGHXButterfly(on: root)
        addGHXStone(on: root)
        addGHXSoil(on: root)
        addGHXCloth(on: root)
        addGHXBase(on: root)
        addGHXShadow(on: root)
        polishSoftIRAPKitBarnMossCrestMaterials(on: root)
    }

    private static func addGHXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGHXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHXBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softIRAPKitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHXStems(on root: SCNNode) {
        if root.childNode(withName: "htGHXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHXStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softIRAPKitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGHXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHXLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softIRAPKitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGHXBees(on root: SCNNode) {
        if root.childNode(withName: "htGHXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHXBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softIRAPKitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHXDew(on root: SCNNode) {
        if root.childNode(withName: "htGHXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHXDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softIRAPKitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGHXGrass(on root: SCNNode) {
        if root.childNode(withName: "htGHXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHXGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softIRAPKitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGHXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGHXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHXButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softIRAPKitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHXStone(on root: SCNNode) {
        if root.childNode(withName: "htGHXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHXStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softIRAPKitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHXSoil(on root: SCNNode) {
        if root.childNode(withName: "htGHXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHXSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIRAPKitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHXCloth(on root: SCNNode) {
        if root.childNode(withName: "htGHXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHXCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIRAPKitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHXBase(on root: SCNNode) {
        if root.childNode(withName: "htGHXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHXBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIRAPKitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHXShadow(on root: SCNNode) {
        if root.childNode(withName: "htGHXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHXShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIRAPKitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIRAPKitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
