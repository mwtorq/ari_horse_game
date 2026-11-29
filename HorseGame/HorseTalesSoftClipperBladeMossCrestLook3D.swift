import SceneKit
import UIKit

/// Soft HT SoftClipperBladeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftClipperBladeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAVOBlooms(on: root)
        addAVOStems(on: root)
        addAVOLeaves(on: root)
        addAVOBees(on: root)
        addAVODew(on: root)
        addAVOGrass(on: root)
        addAVOButterfly(on: root)
        addAVOStone(on: root)
        addAVOSoil(on: root)
        addAVOCloth(on: root)
        addAVOBase(on: root)
        addAVOShadow(on: root)
        polishSoftClipperBladeMossCrestMaterials(on: root)
    }

    private static func addAVOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAVOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softClipperBladeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVOStems(on root: SCNNode) {
        if root.childNode(withName: "htAVOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softClipperBladeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAVOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softClipperBladeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAVOBees(on root: SCNNode) {
        if root.childNode(withName: "htAVOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softClipperBladeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVODew(on root: SCNNode) {
        if root.childNode(withName: "htAVODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softClipperBladeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAVOGrass(on root: SCNNode) {
        if root.childNode(withName: "htAVOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softClipperBladeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAVOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAVOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softClipperBladeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVOStone(on root: SCNNode) {
        if root.childNode(withName: "htAVOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softClipperBladeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVOSoil(on root: SCNNode) {
        if root.childNode(withName: "htAVOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softClipperBladeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVOCloth(on root: SCNNode) {
        if root.childNode(withName: "htAVOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softClipperBladeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVOBase(on root: SCNNode) {
        if root.childNode(withName: "htAVOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softClipperBladeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVOShadow(on root: SCNNode) {
        if root.childNode(withName: "htAVOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softClipperBladeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftClipperBladeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
