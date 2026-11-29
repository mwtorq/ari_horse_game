import SceneKit
import UIKit

/// Soft HT SoftScrubBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrubBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDTWBlooms(on: root)
        addDTWStems(on: root)
        addDTWLeaves(on: root)
        addDTWBees(on: root)
        addDTWDew(on: root)
        addDTWGrass(on: root)
        addDTWButterfly(on: root)
        addDTWStone(on: root)
        addDTWSoil(on: root)
        addDTWCloth(on: root)
        addDTWBase(on: root)
        addDTWShadow(on: root)
        polishSoftScrubBrushMossCrestMaterials(on: root)
    }

    private static func addDTWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDTWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrubBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTWStems(on root: SCNNode) {
        if root.childNode(withName: "htDTWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrubBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDTWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrubBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDTWBees(on root: SCNNode) {
        if root.childNode(withName: "htDTWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrubBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTWDew(on root: SCNNode) {
        if root.childNode(withName: "htDTWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrubBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDTWGrass(on root: SCNNode) {
        if root.childNode(withName: "htDTWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrubBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDTWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDTWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrubBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTWStone(on root: SCNNode) {
        if root.childNode(withName: "htDTWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrubBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTWSoil(on root: SCNNode) {
        if root.childNode(withName: "htDTWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softScrubBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTWCloth(on root: SCNNode) {
        if root.childNode(withName: "htDTWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softScrubBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTWBase(on root: SCNNode) {
        if root.childNode(withName: "htDTWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softScrubBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTWShadow(on root: SCNNode) {
        if root.childNode(withName: "htDTWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softScrubBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrubBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
