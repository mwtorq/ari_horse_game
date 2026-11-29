import SceneKit
import UIKit

/// Soft HT SoftWhipDrivingBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWhipDrivingBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFLJBlooms(on: root)
        addFLJStems(on: root)
        addFLJLeaves(on: root)
        addFLJBees(on: root)
        addFLJDew(on: root)
        addFLJGrass(on: root)
        addFLJButterfly(on: root)
        addFLJStone(on: root)
        addFLJSoil(on: root)
        addFLJCloth(on: root)
        addFLJBase(on: root)
        addFLJShadow(on: root)
        polishSoftWhipDrivingBarnMossCrestMaterials(on: root)
    }

    private static func addFLJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFLJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLJBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softWhipDrivingBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLJStems(on root: SCNNode) {
        if root.childNode(withName: "htFLJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLJStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softWhipDrivingBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFLJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLJLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softWhipDrivingBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFLJBees(on root: SCNNode) {
        if root.childNode(withName: "htFLJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLJBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softWhipDrivingBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLJDew(on root: SCNNode) {
        if root.childNode(withName: "htFLJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLJDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softWhipDrivingBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFLJGrass(on root: SCNNode) {
        if root.childNode(withName: "htFLJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLJGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softWhipDrivingBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFLJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFLJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLJButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softWhipDrivingBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLJStone(on root: SCNNode) {
        if root.childNode(withName: "htFLJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLJStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softWhipDrivingBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLJSoil(on root: SCNNode) {
        if root.childNode(withName: "htFLJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLJSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWhipDrivingBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLJCloth(on root: SCNNode) {
        if root.childNode(withName: "htFLJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLJCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWhipDrivingBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLJBase(on root: SCNNode) {
        if root.childNode(withName: "htFLJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLJBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWhipDrivingBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLJShadow(on root: SCNNode) {
        if root.childNode(withName: "htFLJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLJShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWhipDrivingBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWhipDrivingBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
