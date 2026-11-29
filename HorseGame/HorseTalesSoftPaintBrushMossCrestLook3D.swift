import SceneKit
import UIKit

/// Soft HT SoftPaintBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPaintBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDHMBlooms(on: root)
        addDHMStems(on: root)
        addDHMLeaves(on: root)
        addDHMBees(on: root)
        addDHMDew(on: root)
        addDHMGrass(on: root)
        addDHMButterfly(on: root)
        addDHMStone(on: root)
        addDHMSoil(on: root)
        addDHMCloth(on: root)
        addDHMBase(on: root)
        addDHMShadow(on: root)
        polishSoftPaintBrushMossCrestMaterials(on: root)
    }

    private static func addDHMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDHMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHMBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPaintBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHMStems(on root: SCNNode) {
        if root.childNode(withName: "htDHMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHMStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPaintBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDHMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHMLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPaintBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDHMBees(on root: SCNNode) {
        if root.childNode(withName: "htDHMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHMBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPaintBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHMDew(on root: SCNNode) {
        if root.childNode(withName: "htDHMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHMDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPaintBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDHMGrass(on root: SCNNode) {
        if root.childNode(withName: "htDHMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHMGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPaintBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDHMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDHMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHMButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPaintBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHMStone(on root: SCNNode) {
        if root.childNode(withName: "htDHMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHMStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPaintBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHMSoil(on root: SCNNode) {
        if root.childNode(withName: "htDHMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHMSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPaintBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHMCloth(on root: SCNNode) {
        if root.childNode(withName: "htDHMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHMCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPaintBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHMBase(on root: SCNNode) {
        if root.childNode(withName: "htDHMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHMBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPaintBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHMShadow(on root: SCNNode) {
        if root.childNode(withName: "htDHMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHMShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPaintBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPaintBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
