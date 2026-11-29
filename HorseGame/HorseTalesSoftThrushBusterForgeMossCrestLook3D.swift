import SceneKit
import UIKit

/// Soft HT SoftThrushBusterForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThrushBusterForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFASBlooms(on: root)
        addFASStems(on: root)
        addFASLeaves(on: root)
        addFASBees(on: root)
        addFASDew(on: root)
        addFASGrass(on: root)
        addFASButterfly(on: root)
        addFASStone(on: root)
        addFASSoil(on: root)
        addFASCloth(on: root)
        addFASBase(on: root)
        addFASShadow(on: root)
        polishSoftThrushBusterForgeMossCrestMaterials(on: root)
    }

    private static func addFASBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFASBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFASBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softThrushBusterForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFASStems(on root: SCNNode) {
        if root.childNode(withName: "htFASStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFASStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softThrushBusterForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFASLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFASLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFASLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softThrushBusterForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFASBees(on root: SCNNode) {
        if root.childNode(withName: "htFASBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFASBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softThrushBusterForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFASDew(on root: SCNNode) {
        if root.childNode(withName: "htFASDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFASDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softThrushBusterForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFASGrass(on root: SCNNode) {
        if root.childNode(withName: "htFASGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFASGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softThrushBusterForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFASButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFASButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFASButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softThrushBusterForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFASStone(on root: SCNNode) {
        if root.childNode(withName: "htFASStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFASStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softThrushBusterForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFASSoil(on root: SCNNode) {
        if root.childNode(withName: "htFASSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFASSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softThrushBusterForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFASCloth(on root: SCNNode) {
        if root.childNode(withName: "htFASCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFASCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softThrushBusterForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFASBase(on root: SCNNode) {
        if root.childNode(withName: "htFASBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFASBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softThrushBusterForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFASShadow(on root: SCNNode) {
        if root.childNode(withName: "htFASShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFASShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softThrushBusterForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThrushBusterForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
