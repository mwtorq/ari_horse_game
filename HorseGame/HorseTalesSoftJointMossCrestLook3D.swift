import SceneKit
import UIKit

/// Soft HT SoftJointMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJointMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFyeBlooms(on: root)
        addFyeStems(on: root)
        addFyeLeaves(on: root)
        addFyeBees(on: root)
        addFyeDew(on: root)
        addFyeGrass(on: root)
        addFyeButterfly(on: root)
        addFyeStone(on: root)
        addFyeSoil(on: root)
        addFyeCloth(on: root)
        addFyeBase(on: root)
        addFyeShadow(on: root)
        polishSoftJointMossCrestMaterials(on: root)
    }

    private static func addFyeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFyeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFyeBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softJointMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFyeStems(on root: SCNNode) {
        if root.childNode(withName: "htFyeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFyeStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softJointMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFyeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFyeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFyeLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softJointMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFyeBees(on root: SCNNode) {
        if root.childNode(withName: "htFyeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFyeBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softJointMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFyeDew(on root: SCNNode) {
        if root.childNode(withName: "htFyeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFyeDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softJointMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFyeGrass(on root: SCNNode) {
        if root.childNode(withName: "htFyeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFyeGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softJointMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFyeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFyeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFyeButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softJointMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFyeStone(on root: SCNNode) {
        if root.childNode(withName: "htFyeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFyeStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softJointMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFyeSoil(on root: SCNNode) {
        if root.childNode(withName: "htFyeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFyeSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJointMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFyeCloth(on root: SCNNode) {
        if root.childNode(withName: "htFyeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFyeCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJointMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFyeBase(on root: SCNNode) {
        if root.childNode(withName: "htFyeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFyeBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJointMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFyeShadow(on root: SCNNode) {
        if root.childNode(withName: "htFyeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFyeShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJointMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJointMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
