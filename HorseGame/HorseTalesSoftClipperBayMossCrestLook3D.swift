import SceneKit
import UIKit

/// Soft HT SoftClipperBayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftClipperBayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBAOBlooms(on: root)
        addBAOStems(on: root)
        addBAOLeaves(on: root)
        addBAOBees(on: root)
        addBAODew(on: root)
        addBAOGrass(on: root)
        addBAOButterfly(on: root)
        addBAOStone(on: root)
        addBAOSoil(on: root)
        addBAOCloth(on: root)
        addBAOBase(on: root)
        addBAOShadow(on: root)
        polishSoftClipperBayMossCrestMaterials(on: root)
    }

    private static func addBAOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBAOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAOBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softClipperBayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAOStems(on root: SCNNode) {
        if root.childNode(withName: "htBAOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAOStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softClipperBayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBAOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBAOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAOLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softClipperBayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBAOBees(on root: SCNNode) {
        if root.childNode(withName: "htBAOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAOBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softClipperBayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAODew(on root: SCNNode) {
        if root.childNode(withName: "htBAODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAODew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softClipperBayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBAOGrass(on root: SCNNode) {
        if root.childNode(withName: "htBAOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAOGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softClipperBayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBAOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBAOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAOButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softClipperBayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAOStone(on root: SCNNode) {
        if root.childNode(withName: "htBAOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAOStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softClipperBayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBAOSoil(on root: SCNNode) {
        if root.childNode(withName: "htBAOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAOSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softClipperBayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAOCloth(on root: SCNNode) {
        if root.childNode(withName: "htBAOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAOCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softClipperBayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAOBase(on root: SCNNode) {
        if root.childNode(withName: "htBAOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAOBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softClipperBayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAOShadow(on root: SCNNode) {
        if root.childNode(withName: "htBAOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAOShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softClipperBayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftClipperBayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
