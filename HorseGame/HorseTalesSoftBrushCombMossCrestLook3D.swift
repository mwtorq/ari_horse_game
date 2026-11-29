import SceneKit
import UIKit

/// Soft HT SoftBrushCombMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBrushCombMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDIMBlooms(on: root)
        addDIMStems(on: root)
        addDIMLeaves(on: root)
        addDIMBees(on: root)
        addDIMDew(on: root)
        addDIMGrass(on: root)
        addDIMButterfly(on: root)
        addDIMStone(on: root)
        addDIMSoil(on: root)
        addDIMCloth(on: root)
        addDIMBase(on: root)
        addDIMShadow(on: root)
        polishSoftBrushCombMossCrestMaterials(on: root)
    }

    private static func addDIMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDIMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBrushCombMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIMStems(on root: SCNNode) {
        if root.childNode(withName: "htDIMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBrushCombMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDIMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDIMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBrushCombMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDIMBees(on root: SCNNode) {
        if root.childNode(withName: "htDIMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBrushCombMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIMDew(on root: SCNNode) {
        if root.childNode(withName: "htDIMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBrushCombMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDIMGrass(on root: SCNNode) {
        if root.childNode(withName: "htDIMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBrushCombMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDIMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDIMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBrushCombMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIMStone(on root: SCNNode) {
        if root.childNode(withName: "htDIMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBrushCombMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDIMSoil(on root: SCNNode) {
        if root.childNode(withName: "htDIMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBrushCombMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIMCloth(on root: SCNNode) {
        if root.childNode(withName: "htDIMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBrushCombMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIMBase(on root: SCNNode) {
        if root.childNode(withName: "htDIMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBrushCombMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIMShadow(on root: SCNNode) {
        if root.childNode(withName: "htDIMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBrushCombMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBrushCombMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
