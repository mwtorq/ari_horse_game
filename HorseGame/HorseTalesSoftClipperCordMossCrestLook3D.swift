import SceneKit
import UIKit

/// Soft HT SoftClipperCordMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftClipperCordMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAVNBlooms(on: root)
        addAVNStems(on: root)
        addAVNLeaves(on: root)
        addAVNBees(on: root)
        addAVNDew(on: root)
        addAVNGrass(on: root)
        addAVNButterfly(on: root)
        addAVNStone(on: root)
        addAVNSoil(on: root)
        addAVNCloth(on: root)
        addAVNBase(on: root)
        addAVNShadow(on: root)
        polishSoftClipperCordMossCrestMaterials(on: root)
    }

    private static func addAVNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAVNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVNBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softClipperCordMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVNStems(on root: SCNNode) {
        if root.childNode(withName: "htAVNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVNStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softClipperCordMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAVNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVNLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softClipperCordMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAVNBees(on root: SCNNode) {
        if root.childNode(withName: "htAVNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVNBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softClipperCordMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVNDew(on root: SCNNode) {
        if root.childNode(withName: "htAVNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVNDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softClipperCordMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAVNGrass(on root: SCNNode) {
        if root.childNode(withName: "htAVNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVNGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softClipperCordMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAVNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAVNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVNButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softClipperCordMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVNStone(on root: SCNNode) {
        if root.childNode(withName: "htAVNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVNStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softClipperCordMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVNSoil(on root: SCNNode) {
        if root.childNode(withName: "htAVNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVNSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softClipperCordMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVNCloth(on root: SCNNode) {
        if root.childNode(withName: "htAVNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVNCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softClipperCordMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVNBase(on root: SCNNode) {
        if root.childNode(withName: "htAVNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVNBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softClipperCordMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVNShadow(on root: SCNNode) {
        if root.childNode(withName: "htAVNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVNShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softClipperCordMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftClipperCordMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
