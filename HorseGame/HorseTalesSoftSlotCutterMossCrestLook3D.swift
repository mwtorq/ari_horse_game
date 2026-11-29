import SceneKit
import UIKit

/// Soft HT SoftSlotCutterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSlotCutterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDFHBlooms(on: root)
        addDFHStems(on: root)
        addDFHLeaves(on: root)
        addDFHBees(on: root)
        addDFHDew(on: root)
        addDFHGrass(on: root)
        addDFHButterfly(on: root)
        addDFHStone(on: root)
        addDFHSoil(on: root)
        addDFHCloth(on: root)
        addDFHBase(on: root)
        addDFHShadow(on: root)
        polishSoftSlotCutterMossCrestMaterials(on: root)
    }

    private static func addDFHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDFHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFHBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSlotCutterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFHStems(on root: SCNNode) {
        if root.childNode(withName: "htDFHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFHStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSlotCutterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDFHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFHLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSlotCutterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDFHBees(on root: SCNNode) {
        if root.childNode(withName: "htDFHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFHBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSlotCutterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFHDew(on root: SCNNode) {
        if root.childNode(withName: "htDFHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFHDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSlotCutterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDFHGrass(on root: SCNNode) {
        if root.childNode(withName: "htDFHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFHGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSlotCutterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDFHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDFHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFHButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSlotCutterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFHStone(on root: SCNNode) {
        if root.childNode(withName: "htDFHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFHStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSlotCutterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFHSoil(on root: SCNNode) {
        if root.childNode(withName: "htDFHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFHSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSlotCutterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFHCloth(on root: SCNNode) {
        if root.childNode(withName: "htDFHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFHCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSlotCutterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFHBase(on root: SCNNode) {
        if root.childNode(withName: "htDFHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFHBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSlotCutterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFHShadow(on root: SCNNode) {
        if root.childNode(withName: "htDFHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFHShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSlotCutterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSlotCutterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
