import SceneKit
import UIKit

/// Soft HT SoftChaffCutterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChaffCutterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBSOBlooms(on: root)
        addBSOStems(on: root)
        addBSOLeaves(on: root)
        addBSOBees(on: root)
        addBSODew(on: root)
        addBSOGrass(on: root)
        addBSOButterfly(on: root)
        addBSOStone(on: root)
        addBSOSoil(on: root)
        addBSOCloth(on: root)
        addBSOBase(on: root)
        addBSOShadow(on: root)
        polishSoftChaffCutterMossCrestMaterials(on: root)
    }

    private static func addBSOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBSOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSOBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softChaffCutterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSOStems(on root: SCNNode) {
        if root.childNode(withName: "htBSOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSOStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softChaffCutterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBSOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSOLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softChaffCutterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBSOBees(on root: SCNNode) {
        if root.childNode(withName: "htBSOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSOBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softChaffCutterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSODew(on root: SCNNode) {
        if root.childNode(withName: "htBSODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSODew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softChaffCutterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBSOGrass(on root: SCNNode) {
        if root.childNode(withName: "htBSOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSOGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softChaffCutterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBSOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBSOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSOButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softChaffCutterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSOStone(on root: SCNNode) {
        if root.childNode(withName: "htBSOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSOStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softChaffCutterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSOSoil(on root: SCNNode) {
        if root.childNode(withName: "htBSOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSOSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChaffCutterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSOCloth(on root: SCNNode) {
        if root.childNode(withName: "htBSOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSOCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChaffCutterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSOBase(on root: SCNNode) {
        if root.childNode(withName: "htBSOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSOBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChaffCutterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSOShadow(on root: SCNNode) {
        if root.childNode(withName: "htBSOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSOShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChaffCutterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChaffCutterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
