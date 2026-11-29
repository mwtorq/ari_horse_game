import SceneKit
import UIKit

/// Soft HT SoftBraidingKitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBraidingKitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRbfBlooms(on: root)
        addRbfStems(on: root)
        addRbfLeaves(on: root)
        addRbfBees(on: root)
        addRbfDew(on: root)
        addRbfGrass(on: root)
        addRbfButterfly(on: root)
        addRbfStone(on: root)
        addRbfSoil(on: root)
        addRbfCloth(on: root)
        addRbfBase(on: root)
        addRbfShadow(on: root)
        polishSoftBraidingKitMossCrestMaterials(on: root)
    }

    private static func addRbfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRbfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbfBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBraidingKitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRbfStems(on root: SCNNode) {
        if root.childNode(withName: "htRbfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbfStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBraidingKitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRbfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRbfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbfLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBraidingKitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRbfBees(on root: SCNNode) {
        if root.childNode(withName: "htRbfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbfBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBraidingKitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRbfDew(on root: SCNNode) {
        if root.childNode(withName: "htRbfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbfDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBraidingKitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRbfGrass(on root: SCNNode) {
        if root.childNode(withName: "htRbfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbfGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBraidingKitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRbfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRbfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbfButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBraidingKitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRbfStone(on root: SCNNode) {
        if root.childNode(withName: "htRbfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbfStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBraidingKitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRbfSoil(on root: SCNNode) {
        if root.childNode(withName: "htRbfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbfSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBraidingKitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRbfCloth(on root: SCNNode) {
        if root.childNode(withName: "htRbfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbfCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBraidingKitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRbfBase(on root: SCNNode) {
        if root.childNode(withName: "htRbfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbfBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBraidingKitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRbfShadow(on root: SCNNode) {
        if root.childNode(withName: "htRbfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbfShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBraidingKitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBraidingKitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
