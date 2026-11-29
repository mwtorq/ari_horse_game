import SceneKit
import UIKit

/// Soft HT SoftPigeonLoftMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPigeonLoftMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBMVBlooms(on: root)
        addBMVStems(on: root)
        addBMVLeaves(on: root)
        addBMVBees(on: root)
        addBMVDew(on: root)
        addBMVGrass(on: root)
        addBMVButterfly(on: root)
        addBMVStone(on: root)
        addBMVSoil(on: root)
        addBMVCloth(on: root)
        addBMVBase(on: root)
        addBMVShadow(on: root)
        polishSoftPigeonLoftMossCrestMaterials(on: root)
    }

    private static func addBMVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBMVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMVBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPigeonLoftMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMVStems(on root: SCNNode) {
        if root.childNode(withName: "htBMVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMVStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPigeonLoftMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBMVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMVLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPigeonLoftMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBMVBees(on root: SCNNode) {
        if root.childNode(withName: "htBMVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMVBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPigeonLoftMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMVDew(on root: SCNNode) {
        if root.childNode(withName: "htBMVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMVDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPigeonLoftMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBMVGrass(on root: SCNNode) {
        if root.childNode(withName: "htBMVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMVGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPigeonLoftMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBMVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBMVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMVButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPigeonLoftMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMVStone(on root: SCNNode) {
        if root.childNode(withName: "htBMVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMVStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPigeonLoftMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMVSoil(on root: SCNNode) {
        if root.childNode(withName: "htBMVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMVSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPigeonLoftMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMVCloth(on root: SCNNode) {
        if root.childNode(withName: "htBMVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMVCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPigeonLoftMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMVBase(on root: SCNNode) {
        if root.childNode(withName: "htBMVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMVBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPigeonLoftMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMVShadow(on root: SCNNode) {
        if root.childNode(withName: "htBMVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMVShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPigeonLoftMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPigeonLoftMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
