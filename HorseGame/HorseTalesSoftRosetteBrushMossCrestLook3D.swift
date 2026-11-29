import SceneKit
import UIKit

/// Soft HT SoftRosetteBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosetteBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIRQBlooms(on: root)
        addIRQStems(on: root)
        addIRQLeaves(on: root)
        addIRQBees(on: root)
        addIRQDew(on: root)
        addIRQGrass(on: root)
        addIRQButterfly(on: root)
        addIRQStone(on: root)
        addIRQSoil(on: root)
        addIRQCloth(on: root)
        addIRQBase(on: root)
        addIRQShadow(on: root)
        polishSoftRosetteBrushMossCrestMaterials(on: root)
    }

    private static func addIRQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIRQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosetteBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRQStems(on root: SCNNode) {
        if root.childNode(withName: "htIRQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosetteBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIRQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosetteBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIRQBees(on root: SCNNode) {
        if root.childNode(withName: "htIRQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosetteBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRQDew(on root: SCNNode) {
        if root.childNode(withName: "htIRQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosetteBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIRQGrass(on root: SCNNode) {
        if root.childNode(withName: "htIRQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosetteBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIRQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIRQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosetteBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRQStone(on root: SCNNode) {
        if root.childNode(withName: "htIRQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosetteBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRQSoil(on root: SCNNode) {
        if root.childNode(withName: "htIRQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRosetteBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRQCloth(on root: SCNNode) {
        if root.childNode(withName: "htIRQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRosetteBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRQBase(on root: SCNNode) {
        if root.childNode(withName: "htIRQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRosetteBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRQShadow(on root: SCNNode) {
        if root.childNode(withName: "htIRQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRosetteBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosetteBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
