import SceneKit
import UIKit

/// Soft HT SoftStallKitFirstAidMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallKitFirstAidMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHJVBlooms(on: root)
        addHJVStems(on: root)
        addHJVLeaves(on: root)
        addHJVBees(on: root)
        addHJVDew(on: root)
        addHJVGrass(on: root)
        addHJVButterfly(on: root)
        addHJVStone(on: root)
        addHJVSoil(on: root)
        addHJVCloth(on: root)
        addHJVBase(on: root)
        addHJVShadow(on: root)
        polishSoftStallKitFirstAidMossCrestMaterials(on: root)
    }

    private static func addHJVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHJVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJVBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallKitFirstAidMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJVStems(on root: SCNNode) {
        if root.childNode(withName: "htHJVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJVStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallKitFirstAidMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHJVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJVLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallKitFirstAidMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHJVBees(on root: SCNNode) {
        if root.childNode(withName: "htHJVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJVBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallKitFirstAidMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJVDew(on root: SCNNode) {
        if root.childNode(withName: "htHJVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJVDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallKitFirstAidMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHJVGrass(on root: SCNNode) {
        if root.childNode(withName: "htHJVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJVGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallKitFirstAidMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHJVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHJVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJVButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallKitFirstAidMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJVStone(on root: SCNNode) {
        if root.childNode(withName: "htHJVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJVStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallKitFirstAidMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJVSoil(on root: SCNNode) {
        if root.childNode(withName: "htHJVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJVSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStallKitFirstAidMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJVCloth(on root: SCNNode) {
        if root.childNode(withName: "htHJVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJVCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStallKitFirstAidMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJVBase(on root: SCNNode) {
        if root.childNode(withName: "htHJVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJVBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStallKitFirstAidMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJVShadow(on root: SCNNode) {
        if root.childNode(withName: "htHJVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJVShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStallKitFirstAidMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallKitFirstAidMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
