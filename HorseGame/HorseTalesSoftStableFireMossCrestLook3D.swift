import SceneKit
import UIKit

/// Soft HT SoftStableFireMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableFireMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGRVBlooms(on: root)
        addGRVStems(on: root)
        addGRVLeaves(on: root)
        addGRVBees(on: root)
        addGRVDew(on: root)
        addGRVGrass(on: root)
        addGRVButterfly(on: root)
        addGRVStone(on: root)
        addGRVSoil(on: root)
        addGRVCloth(on: root)
        addGRVBase(on: root)
        addGRVShadow(on: root)
        polishSoftStableFireMossCrestMaterials(on: root)
    }

    private static func addGRVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGRVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRVBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableFireMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRVStems(on root: SCNNode) {
        if root.childNode(withName: "htGRVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRVStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableFireMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGRVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRVLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableFireMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGRVBees(on root: SCNNode) {
        if root.childNode(withName: "htGRVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRVBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableFireMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRVDew(on root: SCNNode) {
        if root.childNode(withName: "htGRVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRVDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableFireMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGRVGrass(on root: SCNNode) {
        if root.childNode(withName: "htGRVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRVGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableFireMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGRVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGRVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRVButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableFireMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRVStone(on root: SCNNode) {
        if root.childNode(withName: "htGRVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRVStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableFireMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRVSoil(on root: SCNNode) {
        if root.childNode(withName: "htGRVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRVSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStableFireMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRVCloth(on root: SCNNode) {
        if root.childNode(withName: "htGRVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRVCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStableFireMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRVBase(on root: SCNNode) {
        if root.childNode(withName: "htGRVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRVBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStableFireMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRVShadow(on root: SCNNode) {
        if root.childNode(withName: "htGRVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRVShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStableFireMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableFireMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
