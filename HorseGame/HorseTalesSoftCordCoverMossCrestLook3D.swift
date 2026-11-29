import SceneKit
import UIKit

/// Soft HT SoftCordCoverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCordCoverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEAVBlooms(on: root)
        addEAVStems(on: root)
        addEAVLeaves(on: root)
        addEAVBees(on: root)
        addEAVDew(on: root)
        addEAVGrass(on: root)
        addEAVButterfly(on: root)
        addEAVStone(on: root)
        addEAVSoil(on: root)
        addEAVCloth(on: root)
        addEAVBase(on: root)
        addEAVShadow(on: root)
        polishSoftCordCoverMossCrestMaterials(on: root)
    }

    private static func addEAVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEAVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAVBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCordCoverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAVStems(on root: SCNNode) {
        if root.childNode(withName: "htEAVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAVStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCordCoverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEAVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEAVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAVLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCordCoverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEAVBees(on root: SCNNode) {
        if root.childNode(withName: "htEAVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAVBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCordCoverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAVDew(on root: SCNNode) {
        if root.childNode(withName: "htEAVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAVDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCordCoverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEAVGrass(on root: SCNNode) {
        if root.childNode(withName: "htEAVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAVGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCordCoverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEAVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEAVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAVButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCordCoverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAVStone(on root: SCNNode) {
        if root.childNode(withName: "htEAVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAVStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCordCoverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEAVSoil(on root: SCNNode) {
        if root.childNode(withName: "htEAVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAVSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCordCoverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAVCloth(on root: SCNNode) {
        if root.childNode(withName: "htEAVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAVCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCordCoverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAVBase(on root: SCNNode) {
        if root.childNode(withName: "htEAVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAVBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCordCoverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAVShadow(on root: SCNNode) {
        if root.childNode(withName: "htEAVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAVShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCordCoverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCordCoverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
