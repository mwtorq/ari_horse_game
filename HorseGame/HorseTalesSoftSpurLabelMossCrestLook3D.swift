import SceneKit
import UIKit

/// Soft HT SoftSpurLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpurLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIBVBlooms(on: root)
        addIBVStems(on: root)
        addIBVLeaves(on: root)
        addIBVBees(on: root)
        addIBVDew(on: root)
        addIBVGrass(on: root)
        addIBVButterfly(on: root)
        addIBVStone(on: root)
        addIBVSoil(on: root)
        addIBVCloth(on: root)
        addIBVBase(on: root)
        addIBVShadow(on: root)
        polishSoftSpurLabelMossCrestMaterials(on: root)
    }

    private static func addIBVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIBVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBVBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpurLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBVStems(on root: SCNNode) {
        if root.childNode(withName: "htIBVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBVStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpurLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIBVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBVLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpurLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIBVBees(on root: SCNNode) {
        if root.childNode(withName: "htIBVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBVBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpurLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBVDew(on root: SCNNode) {
        if root.childNode(withName: "htIBVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBVDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpurLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIBVGrass(on root: SCNNode) {
        if root.childNode(withName: "htIBVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBVGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpurLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIBVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIBVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBVButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpurLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBVStone(on root: SCNNode) {
        if root.childNode(withName: "htIBVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBVStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpurLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBVSoil(on root: SCNNode) {
        if root.childNode(withName: "htIBVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBVSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpurLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBVCloth(on root: SCNNode) {
        if root.childNode(withName: "htIBVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBVCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpurLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBVBase(on root: SCNNode) {
        if root.childNode(withName: "htIBVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBVBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpurLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBVShadow(on root: SCNNode) {
        if root.childNode(withName: "htIBVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBVShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpurLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpurLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
