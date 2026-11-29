import SceneKit
import UIKit

/// Soft HT SoftBrushingBootHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBrushingBootHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFBYBlooms(on: root)
        addFBYStems(on: root)
        addFBYLeaves(on: root)
        addFBYBees(on: root)
        addFBYDew(on: root)
        addFBYGrass(on: root)
        addFBYButterfly(on: root)
        addFBYStone(on: root)
        addFBYSoil(on: root)
        addFBYCloth(on: root)
        addFBYBase(on: root)
        addFBYShadow(on: root)
        polishSoftBrushingBootHoofMossCrestMaterials(on: root)
    }

    private static func addFBYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFBYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBrushingBootHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBYStems(on root: SCNNode) {
        if root.childNode(withName: "htFBYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBrushingBootHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFBYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBrushingBootHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFBYBees(on root: SCNNode) {
        if root.childNode(withName: "htFBYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBrushingBootHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBYDew(on root: SCNNode) {
        if root.childNode(withName: "htFBYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBrushingBootHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFBYGrass(on root: SCNNode) {
        if root.childNode(withName: "htFBYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBrushingBootHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFBYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFBYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBrushingBootHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBYStone(on root: SCNNode) {
        if root.childNode(withName: "htFBYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBrushingBootHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBYSoil(on root: SCNNode) {
        if root.childNode(withName: "htFBYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBrushingBootHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBYCloth(on root: SCNNode) {
        if root.childNode(withName: "htFBYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBrushingBootHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBYBase(on root: SCNNode) {
        if root.childNode(withName: "htFBYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBrushingBootHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBYShadow(on root: SCNNode) {
        if root.childNode(withName: "htFBYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBrushingBootHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBrushingBootHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
