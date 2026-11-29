import SceneKit
import UIKit

/// Soft HT MorningGloryCoil accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesMorningGloryCoilLook3D {

    static func applyAll(on root: SCNNode) {
        addMorBlooms(on: root)
        addMorStems(on: root)
        addMorLeaves(on: root)
        addMorBees(on: root)
        addMorDew(on: root)
        addMorGrass(on: root)
        addMorButterfly(on: root)
        addMorStone(on: root)
        addMorSoil(on: root)
        addMorCloth(on: root)
        addMorBase(on: root)
        addMorShadow(on: root)
        polishMorningGloryCoilMaterials(on: root)
    }

    private static func addMorBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMorBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMorBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.morningGloryCoilBloom(index: i)
            b.position = SCNVector3(p.x + -0.9 + Float(i % 4) * 0.12, 0.28, p.z + -0.7 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMorStems(on root: SCNNode) {
        if root.childNode(withName: "htMorStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMorStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let s = GeometryKit3D.morningGloryCoilStem(index: i)
            s.position = SCNVector3(p.x + -0.9 + Float(i % 4) * 0.12, 0.14, p.z + -0.7 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addMorLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMorLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMorLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.morningGloryCoilLeaf(index: i)
            l.position = SCNVector3(p.x + -0.9500000000000001 + Float(i) * 0.12, 0.1, p.z + -0.75)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMorBees(on root: SCNNode) {
        if root.childNode(withName: "htMorBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMorBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.morningGloryCoilBee(index: i)
            b.position = SCNVector3(p.x + -0.8 + Float(i) * 0.12, 0.42, p.z + -0.6)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMorDew(on root: SCNNode) {
        if root.childNode(withName: "htMorDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMorDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.morningGloryCoilDew(index: i)
            d.position = SCNVector3(p.x + -0.85 + Float(i) * 0.08, 0.22, p.z + -0.6499999999999999)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMorGrass(on root: SCNNode) {
        if root.childNode(withName: "htMorGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMorGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.morningGloryCoilGrass(index: i)
            g.position = SCNVector3(p.x + -1.0 + Float(i) * 0.1, 0.1, p.z + -0.7999999999999999)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMorButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMorButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMorButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.morningGloryCoilButterfly(index: i)
            b.position = SCNVector3(p.x + -0.75 + Float(i) * 0.2, 0.48, p.z + -0.5499999999999999)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMorStone(on root: SCNNode) {
        if root.childNode(withName: "htMorStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMorStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let s = GeometryKit3D.morningGloryCoilStone(index: i)
            s.position = SCNVector3(p.x + -1.05 + Float(i) * 0.18, 0.05, p.z + -0.5499999999999999)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addMorSoil(on root: SCNNode) {
        if root.childNode(withName: "htMorSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMorSoil"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.morningGloryCoilSoil()
        s.position = SCNVector3(p.x + -0.75, 0.03, p.z + -0.6499999999999999)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addMorCloth(on root: SCNNode) {
        if root.childNode(withName: "htMorCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMorCloth"
        let p = WorldCoords3D.place(.barn)
        let c = GeometryKit3D.morningGloryCoilCloth()
        c.position = SCNVector3(p.x + -0.75, 0.04, p.z + -0.6499999999999999)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addMorBase(on root: SCNNode) {
        if root.childNode(withName: "htMorBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMorBase"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.morningGloryCoilBase()
        b.position = SCNVector3(p.x + -0.75, 0.01, p.z + -0.6499999999999999)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addMorShadow(on root: SCNNode) {
        if root.childNode(withName: "htMorShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMorShadow"
        let p = WorldCoords3D.place(.barn)
        let sh = GeometryKit3D.morningGloryCoilShadow()
        sh.position = SCNVector3(p.x + -0.75, 0.005, p.z + -0.6499999999999999)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishMorningGloryCoilMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
