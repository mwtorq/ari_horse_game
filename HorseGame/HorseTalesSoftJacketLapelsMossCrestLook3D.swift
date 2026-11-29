import SceneKit
import UIKit

/// Soft HT SoftJacketLapelsMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJacketLapelsMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIIVBlooms(on: root)
        addIIVStems(on: root)
        addIIVLeaves(on: root)
        addIIVBees(on: root)
        addIIVDew(on: root)
        addIIVGrass(on: root)
        addIIVButterfly(on: root)
        addIIVStone(on: root)
        addIIVSoil(on: root)
        addIIVCloth(on: root)
        addIIVBase(on: root)
        addIIVShadow(on: root)
        polishSoftJacketLapelsMossCrestMaterials(on: root)
    }

    private static func addIIVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIIVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIVBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softJacketLapelsMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIVStems(on root: SCNNode) {
        if root.childNode(withName: "htIIVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIVStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softJacketLapelsMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIIVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIIVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIVLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softJacketLapelsMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIIVBees(on root: SCNNode) {
        if root.childNode(withName: "htIIVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIVBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softJacketLapelsMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIVDew(on root: SCNNode) {
        if root.childNode(withName: "htIIVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIVDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softJacketLapelsMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIIVGrass(on root: SCNNode) {
        if root.childNode(withName: "htIIVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIVGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softJacketLapelsMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIIVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIIVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIVButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softJacketLapelsMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIVStone(on root: SCNNode) {
        if root.childNode(withName: "htIIVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIVStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softJacketLapelsMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIIVSoil(on root: SCNNode) {
        if root.childNode(withName: "htIIVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIVSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJacketLapelsMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIVCloth(on root: SCNNode) {
        if root.childNode(withName: "htIIVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIVCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJacketLapelsMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIVBase(on root: SCNNode) {
        if root.childNode(withName: "htIIVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIVBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJacketLapelsMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIVShadow(on root: SCNNode) {
        if root.childNode(withName: "htIIVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIVShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJacketLapelsMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJacketLapelsMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
