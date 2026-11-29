import SceneKit
import UIKit

/// Soft HT SoftMexicanHatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMexicanHatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMhcBlooms(on: root)
        addMhcStems(on: root)
        addMhcLeaves(on: root)
        addMhcBees(on: root)
        addMhcDew(on: root)
        addMhcGrass(on: root)
        addMhcButterfly(on: root)
        addMhcStone(on: root)
        addMhcSoil(on: root)
        addMhcCloth(on: root)
        addMhcBase(on: root)
        addMhcShadow(on: root)
        polishSoftMexicanHatCrestMaterials(on: root)
    }

    private static func addMhcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMhcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhcBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMexicanHatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMhcStems(on root: SCNNode) {
        if root.childNode(withName: "htMhcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhcStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMexicanHatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMhcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMhcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhcLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMexicanHatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMhcBees(on root: SCNNode) {
        if root.childNode(withName: "htMhcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhcBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMexicanHatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMhcDew(on root: SCNNode) {
        if root.childNode(withName: "htMhcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhcDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMexicanHatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMhcGrass(on root: SCNNode) {
        if root.childNode(withName: "htMhcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhcGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMexicanHatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMhcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMhcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhcButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMexicanHatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMhcStone(on root: SCNNode) {
        if root.childNode(withName: "htMhcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhcStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMexicanHatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMhcSoil(on root: SCNNode) {
        if root.childNode(withName: "htMhcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhcSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMexicanHatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMhcCloth(on root: SCNNode) {
        if root.childNode(withName: "htMhcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhcCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMexicanHatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMhcBase(on root: SCNNode) {
        if root.childNode(withName: "htMhcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhcBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMexicanHatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMhcShadow(on root: SCNNode) {
        if root.childNode(withName: "htMhcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhcShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMexicanHatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMexicanHatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
