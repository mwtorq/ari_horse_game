import SceneKit
import UIKit

/// Soft HT SoftTrainingHalterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrainingHalterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFZNBlooms(on: root)
        addFZNStems(on: root)
        addFZNLeaves(on: root)
        addFZNBees(on: root)
        addFZNDew(on: root)
        addFZNGrass(on: root)
        addFZNButterfly(on: root)
        addFZNStone(on: root)
        addFZNSoil(on: root)
        addFZNCloth(on: root)
        addFZNBase(on: root)
        addFZNShadow(on: root)
        polishSoftTrainingHalterMossCrestMaterials(on: root)
    }

    private static func addFZNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFZNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrainingHalterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZNStems(on root: SCNNode) {
        if root.childNode(withName: "htFZNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrainingHalterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFZNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrainingHalterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFZNBees(on root: SCNNode) {
        if root.childNode(withName: "htFZNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrainingHalterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZNDew(on root: SCNNode) {
        if root.childNode(withName: "htFZNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrainingHalterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFZNGrass(on root: SCNNode) {
        if root.childNode(withName: "htFZNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrainingHalterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFZNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFZNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrainingHalterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZNStone(on root: SCNNode) {
        if root.childNode(withName: "htFZNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrainingHalterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZNSoil(on root: SCNNode) {
        if root.childNode(withName: "htFZNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrainingHalterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZNCloth(on root: SCNNode) {
        if root.childNode(withName: "htFZNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrainingHalterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZNBase(on root: SCNNode) {
        if root.childNode(withName: "htFZNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrainingHalterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZNShadow(on root: SCNNode) {
        if root.childNode(withName: "htFZNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrainingHalterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrainingHalterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
