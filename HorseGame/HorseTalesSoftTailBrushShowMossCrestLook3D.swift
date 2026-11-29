import SceneKit
import UIKit

/// Soft HT SoftTailBrushShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTailBrushShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGAOBlooms(on: root)
        addGAOStems(on: root)
        addGAOLeaves(on: root)
        addGAOBees(on: root)
        addGAODew(on: root)
        addGAOGrass(on: root)
        addGAOButterfly(on: root)
        addGAOStone(on: root)
        addGAOSoil(on: root)
        addGAOCloth(on: root)
        addGAOBase(on: root)
        addGAOShadow(on: root)
        polishSoftTailBrushShowMossCrestMaterials(on: root)
    }

    private static func addGAOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGAOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTailBrushShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAOStems(on root: SCNNode) {
        if root.childNode(withName: "htGAOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTailBrushShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGAOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGAOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTailBrushShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGAOBees(on root: SCNNode) {
        if root.childNode(withName: "htGAOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTailBrushShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAODew(on root: SCNNode) {
        if root.childNode(withName: "htGAODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTailBrushShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGAOGrass(on root: SCNNode) {
        if root.childNode(withName: "htGAOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTailBrushShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGAOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGAOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTailBrushShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAOStone(on root: SCNNode) {
        if root.childNode(withName: "htGAOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTailBrushShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGAOSoil(on root: SCNNode) {
        if root.childNode(withName: "htGAOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTailBrushShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAOCloth(on root: SCNNode) {
        if root.childNode(withName: "htGAOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTailBrushShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAOBase(on root: SCNNode) {
        if root.childNode(withName: "htGAOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTailBrushShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAOShadow(on root: SCNNode) {
        if root.childNode(withName: "htGAOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTailBrushShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTailBrushShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
