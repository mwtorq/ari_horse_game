import SceneKit
import UIKit

/// Soft HT SoftStableSheetBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableSheetBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFGYBlooms(on: root)
        addFGYStems(on: root)
        addFGYLeaves(on: root)
        addFGYBees(on: root)
        addFGYDew(on: root)
        addFGYGrass(on: root)
        addFGYButterfly(on: root)
        addFGYStone(on: root)
        addFGYSoil(on: root)
        addFGYCloth(on: root)
        addFGYBase(on: root)
        addFGYShadow(on: root)
        polishSoftStableSheetBarnMossCrestMaterials(on: root)
    }

    private static func addFGYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFGYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGYBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableSheetBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGYStems(on root: SCNNode) {
        if root.childNode(withName: "htFGYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGYStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableSheetBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFGYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGYLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableSheetBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFGYBees(on root: SCNNode) {
        if root.childNode(withName: "htFGYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGYBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableSheetBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGYDew(on root: SCNNode) {
        if root.childNode(withName: "htFGYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGYDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableSheetBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFGYGrass(on root: SCNNode) {
        if root.childNode(withName: "htFGYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGYGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableSheetBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFGYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFGYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGYButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableSheetBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGYStone(on root: SCNNode) {
        if root.childNode(withName: "htFGYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGYStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableSheetBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGYSoil(on root: SCNNode) {
        if root.childNode(withName: "htFGYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGYSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStableSheetBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGYCloth(on root: SCNNode) {
        if root.childNode(withName: "htFGYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGYCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStableSheetBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGYBase(on root: SCNNode) {
        if root.childNode(withName: "htFGYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGYBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStableSheetBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGYShadow(on root: SCNNode) {
        if root.childNode(withName: "htFGYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGYShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStableSheetBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableSheetBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
