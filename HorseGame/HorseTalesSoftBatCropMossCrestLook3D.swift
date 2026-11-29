import SceneKit
import UIKit

/// Soft HT SoftBatCropMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBatCropMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBWQBlooms(on: root)
        addBWQStems(on: root)
        addBWQLeaves(on: root)
        addBWQBees(on: root)
        addBWQDew(on: root)
        addBWQGrass(on: root)
        addBWQButterfly(on: root)
        addBWQStone(on: root)
        addBWQSoil(on: root)
        addBWQCloth(on: root)
        addBWQBase(on: root)
        addBWQShadow(on: root)
        polishSoftBatCropMossCrestMaterials(on: root)
    }

    private static func addBWQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBWQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBatCropMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWQStems(on root: SCNNode) {
        if root.childNode(withName: "htBWQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBatCropMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBWQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBatCropMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBWQBees(on root: SCNNode) {
        if root.childNode(withName: "htBWQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBatCropMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWQDew(on root: SCNNode) {
        if root.childNode(withName: "htBWQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBatCropMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBWQGrass(on root: SCNNode) {
        if root.childNode(withName: "htBWQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBatCropMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBWQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBWQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBatCropMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWQStone(on root: SCNNode) {
        if root.childNode(withName: "htBWQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBatCropMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWQSoil(on root: SCNNode) {
        if root.childNode(withName: "htBWQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBatCropMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWQCloth(on root: SCNNode) {
        if root.childNode(withName: "htBWQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBatCropMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWQBase(on root: SCNNode) {
        if root.childNode(withName: "htBWQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBatCropMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWQShadow(on root: SCNNode) {
        if root.childNode(withName: "htBWQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBatCropMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBatCropMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
