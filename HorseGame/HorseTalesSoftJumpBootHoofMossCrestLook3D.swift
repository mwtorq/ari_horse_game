import SceneKit
import UIKit

/// Soft HT SoftJumpBootHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpBootHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFCQBlooms(on: root)
        addFCQStems(on: root)
        addFCQLeaves(on: root)
        addFCQBees(on: root)
        addFCQDew(on: root)
        addFCQGrass(on: root)
        addFCQButterfly(on: root)
        addFCQStone(on: root)
        addFCQSoil(on: root)
        addFCQCloth(on: root)
        addFCQBase(on: root)
        addFCQShadow(on: root)
        polishSoftJumpBootHoofMossCrestMaterials(on: root)
    }

    private static func addFCQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFCQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCQBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpBootHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCQStems(on root: SCNNode) {
        if root.childNode(withName: "htFCQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCQStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpBootHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFCQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCQLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpBootHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFCQBees(on root: SCNNode) {
        if root.childNode(withName: "htFCQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCQBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpBootHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCQDew(on root: SCNNode) {
        if root.childNode(withName: "htFCQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCQDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpBootHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFCQGrass(on root: SCNNode) {
        if root.childNode(withName: "htFCQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCQGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpBootHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFCQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFCQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCQButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpBootHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCQStone(on root: SCNNode) {
        if root.childNode(withName: "htFCQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCQStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpBootHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCQSoil(on root: SCNNode) {
        if root.childNode(withName: "htFCQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCQSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJumpBootHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCQCloth(on root: SCNNode) {
        if root.childNode(withName: "htFCQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCQCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJumpBootHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCQBase(on root: SCNNode) {
        if root.childNode(withName: "htFCQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCQBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJumpBootHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCQShadow(on root: SCNNode) {
        if root.childNode(withName: "htFCQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCQShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJumpBootHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpBootHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
