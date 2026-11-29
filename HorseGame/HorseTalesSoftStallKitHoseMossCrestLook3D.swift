import SceneKit
import UIKit

/// Soft HT SoftStallKitHoseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallKitHoseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHJBBlooms(on: root)
        addHJBStems(on: root)
        addHJBLeaves(on: root)
        addHJBBees(on: root)
        addHJBDew(on: root)
        addHJBGrass(on: root)
        addHJBButterfly(on: root)
        addHJBStone(on: root)
        addHJBSoil(on: root)
        addHJBCloth(on: root)
        addHJBBase(on: root)
        addHJBShadow(on: root)
        polishSoftStallKitHoseMossCrestMaterials(on: root)
    }

    private static func addHJBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHJBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJBBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallKitHoseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJBStems(on root: SCNNode) {
        if root.childNode(withName: "htHJBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJBStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallKitHoseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHJBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJBLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallKitHoseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHJBBees(on root: SCNNode) {
        if root.childNode(withName: "htHJBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJBBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallKitHoseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJBDew(on root: SCNNode) {
        if root.childNode(withName: "htHJBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJBDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallKitHoseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHJBGrass(on root: SCNNode) {
        if root.childNode(withName: "htHJBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJBGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallKitHoseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHJBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHJBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJBButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallKitHoseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJBStone(on root: SCNNode) {
        if root.childNode(withName: "htHJBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJBStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallKitHoseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJBSoil(on root: SCNNode) {
        if root.childNode(withName: "htHJBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJBSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStallKitHoseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJBCloth(on root: SCNNode) {
        if root.childNode(withName: "htHJBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJBCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStallKitHoseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJBBase(on root: SCNNode) {
        if root.childNode(withName: "htHJBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJBBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStallKitHoseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJBShadow(on root: SCNNode) {
        if root.childNode(withName: "htHJBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJBShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStallKitHoseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallKitHoseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
