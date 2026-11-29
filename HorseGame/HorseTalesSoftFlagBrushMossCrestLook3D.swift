import SceneKit
import UIKit

/// Soft HT SoftFlagBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlagBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIWOBlooms(on: root)
        addIWOStems(on: root)
        addIWOLeaves(on: root)
        addIWOBees(on: root)
        addIWODew(on: root)
        addIWOGrass(on: root)
        addIWOButterfly(on: root)
        addIWOStone(on: root)
        addIWOSoil(on: root)
        addIWOCloth(on: root)
        addIWOBase(on: root)
        addIWOShadow(on: root)
        polishSoftFlagBrushMossCrestMaterials(on: root)
    }

    private static func addIWOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIWOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlagBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWOStems(on root: SCNNode) {
        if root.childNode(withName: "htIWOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlagBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIWOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlagBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIWOBees(on root: SCNNode) {
        if root.childNode(withName: "htIWOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlagBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWODew(on root: SCNNode) {
        if root.childNode(withName: "htIWODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlagBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIWOGrass(on root: SCNNode) {
        if root.childNode(withName: "htIWOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlagBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIWOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIWOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlagBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWOStone(on root: SCNNode) {
        if root.childNode(withName: "htIWOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlagBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWOSoil(on root: SCNNode) {
        if root.childNode(withName: "htIWOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlagBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWOCloth(on root: SCNNode) {
        if root.childNode(withName: "htIWOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlagBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWOBase(on root: SCNNode) {
        if root.childNode(withName: "htIWOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlagBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWOShadow(on root: SCNNode) {
        if root.childNode(withName: "htIWOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlagBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlagBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
