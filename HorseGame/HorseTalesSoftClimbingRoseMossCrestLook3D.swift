import SceneKit
import UIKit

/// Soft HT SoftClimbingRoseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftClimbingRoseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCcqBlooms(on: root)
        addCcqStems(on: root)
        addCcqLeaves(on: root)
        addCcqBees(on: root)
        addCcqDew(on: root)
        addCcqGrass(on: root)
        addCcqButterfly(on: root)
        addCcqStone(on: root)
        addCcqSoil(on: root)
        addCcqCloth(on: root)
        addCcqBase(on: root)
        addCcqShadow(on: root)
        polishSoftClimbingRoseMossCrestMaterials(on: root)
    }

    private static func addCcqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCcqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCcqBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softClimbingRoseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCcqStems(on root: SCNNode) {
        if root.childNode(withName: "htCcqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCcqStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softClimbingRoseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCcqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCcqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCcqLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softClimbingRoseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCcqBees(on root: SCNNode) {
        if root.childNode(withName: "htCcqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCcqBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softClimbingRoseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCcqDew(on root: SCNNode) {
        if root.childNode(withName: "htCcqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCcqDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softClimbingRoseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCcqGrass(on root: SCNNode) {
        if root.childNode(withName: "htCcqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCcqGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softClimbingRoseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCcqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCcqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCcqButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softClimbingRoseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCcqStone(on root: SCNNode) {
        if root.childNode(withName: "htCcqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCcqStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softClimbingRoseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCcqSoil(on root: SCNNode) {
        if root.childNode(withName: "htCcqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCcqSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softClimbingRoseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCcqCloth(on root: SCNNode) {
        if root.childNode(withName: "htCcqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCcqCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softClimbingRoseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCcqBase(on root: SCNNode) {
        if root.childNode(withName: "htCcqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCcqBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softClimbingRoseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCcqShadow(on root: SCNNode) {
        if root.childNode(withName: "htCcqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCcqShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softClimbingRoseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftClimbingRoseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
