import SceneKit
import UIKit

/// Soft HT SoftStableTrackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableTrackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGQYBlooms(on: root)
        addGQYStems(on: root)
        addGQYLeaves(on: root)
        addGQYBees(on: root)
        addGQYDew(on: root)
        addGQYGrass(on: root)
        addGQYButterfly(on: root)
        addGQYStone(on: root)
        addGQYSoil(on: root)
        addGQYCloth(on: root)
        addGQYBase(on: root)
        addGQYShadow(on: root)
        polishSoftStableTrackMossCrestMaterials(on: root)
    }

    private static func addGQYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGQYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableTrackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQYStems(on root: SCNNode) {
        if root.childNode(withName: "htGQYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableTrackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGQYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableTrackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGQYBees(on root: SCNNode) {
        if root.childNode(withName: "htGQYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableTrackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQYDew(on root: SCNNode) {
        if root.childNode(withName: "htGQYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableTrackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGQYGrass(on root: SCNNode) {
        if root.childNode(withName: "htGQYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableTrackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGQYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGQYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableTrackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQYStone(on root: SCNNode) {
        if root.childNode(withName: "htGQYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableTrackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQYSoil(on root: SCNNode) {
        if root.childNode(withName: "htGQYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStableTrackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQYCloth(on root: SCNNode) {
        if root.childNode(withName: "htGQYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStableTrackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQYBase(on root: SCNNode) {
        if root.childNode(withName: "htGQYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStableTrackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQYShadow(on root: SCNNode) {
        if root.childNode(withName: "htGQYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStableTrackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableTrackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
