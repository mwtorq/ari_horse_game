import SceneKit
import UIKit

/// Soft HT SoftBlackEyed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlackEyedLook3D {

    static func applyAll(on root: SCNNode) {
        addBeyBlooms(on: root)
        addBeyStems(on: root)
        addBeyLeaves(on: root)
        addBeyBees(on: root)
        addBeyDew(on: root)
        addBeyGrass(on: root)
        addBeyButterfly(on: root)
        addBeyStone(on: root)
        addBeySoil(on: root)
        addBeyCloth(on: root)
        addBeyBase(on: root)
        addBeyShadow(on: root)
        polishSoftBlackEyedMaterials(on: root)
    }

    private static func addBeyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBeyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBeyBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlackEyedBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBeyStems(on root: SCNNode) {
        if root.childNode(withName: "htBeyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBeyStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlackEyedStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBeyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBeyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBeyLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlackEyedLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBeyBees(on root: SCNNode) {
        if root.childNode(withName: "htBeyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBeyBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlackEyedBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBeyDew(on root: SCNNode) {
        if root.childNode(withName: "htBeyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBeyDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlackEyedDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBeyGrass(on root: SCNNode) {
        if root.childNode(withName: "htBeyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBeyGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlackEyedGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBeyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBeyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBeyButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlackEyedButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBeyStone(on root: SCNNode) {
        if root.childNode(withName: "htBeyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBeyStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlackEyedStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBeySoil(on root: SCNNode) {
        if root.childNode(withName: "htBeySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBeySoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlackEyedSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBeyCloth(on root: SCNNode) {
        if root.childNode(withName: "htBeyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBeyCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlackEyedCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBeyBase(on root: SCNNode) {
        if root.childNode(withName: "htBeyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBeyBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlackEyedBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBeyShadow(on root: SCNNode) {
        if root.childNode(withName: "htBeyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBeyShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlackEyedShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlackEyedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
