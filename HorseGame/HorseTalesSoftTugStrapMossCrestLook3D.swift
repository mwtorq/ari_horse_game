import SceneKit
import UIKit

/// Soft HT SoftTugStrapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTugStrapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBWGBlooms(on: root)
        addBWGStems(on: root)
        addBWGLeaves(on: root)
        addBWGBees(on: root)
        addBWGDew(on: root)
        addBWGGrass(on: root)
        addBWGButterfly(on: root)
        addBWGStone(on: root)
        addBWGSoil(on: root)
        addBWGCloth(on: root)
        addBWGBase(on: root)
        addBWGShadow(on: root)
        polishSoftTugStrapMossCrestMaterials(on: root)
    }

    private static func addBWGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBWGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWGBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTugStrapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWGStems(on root: SCNNode) {
        if root.childNode(withName: "htBWGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWGStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTugStrapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBWGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWGLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTugStrapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBWGBees(on root: SCNNode) {
        if root.childNode(withName: "htBWGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWGBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTugStrapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWGDew(on root: SCNNode) {
        if root.childNode(withName: "htBWGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWGDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTugStrapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBWGGrass(on root: SCNNode) {
        if root.childNode(withName: "htBWGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWGGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTugStrapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBWGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBWGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWGButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTugStrapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWGStone(on root: SCNNode) {
        if root.childNode(withName: "htBWGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWGStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTugStrapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWGSoil(on root: SCNNode) {
        if root.childNode(withName: "htBWGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWGSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTugStrapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWGCloth(on root: SCNNode) {
        if root.childNode(withName: "htBWGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWGCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTugStrapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWGBase(on root: SCNNode) {
        if root.childNode(withName: "htBWGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWGBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTugStrapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWGShadow(on root: SCNNode) {
        if root.childNode(withName: "htBWGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWGShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTugStrapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTugStrapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
