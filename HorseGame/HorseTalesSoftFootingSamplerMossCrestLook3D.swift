import SceneKit
import UIKit

/// Soft HT SoftFootingSamplerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFootingSamplerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFZBBlooms(on: root)
        addFZBStems(on: root)
        addFZBLeaves(on: root)
        addFZBBees(on: root)
        addFZBDew(on: root)
        addFZBGrass(on: root)
        addFZBButterfly(on: root)
        addFZBStone(on: root)
        addFZBSoil(on: root)
        addFZBCloth(on: root)
        addFZBBase(on: root)
        addFZBShadow(on: root)
        polishSoftFootingSamplerMossCrestMaterials(on: root)
    }

    private static func addFZBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFZBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFootingSamplerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZBStems(on root: SCNNode) {
        if root.childNode(withName: "htFZBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFootingSamplerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFZBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFootingSamplerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFZBBees(on root: SCNNode) {
        if root.childNode(withName: "htFZBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFootingSamplerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZBDew(on root: SCNNode) {
        if root.childNode(withName: "htFZBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFootingSamplerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFZBGrass(on root: SCNNode) {
        if root.childNode(withName: "htFZBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFootingSamplerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFZBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFZBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFootingSamplerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZBStone(on root: SCNNode) {
        if root.childNode(withName: "htFZBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFootingSamplerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZBSoil(on root: SCNNode) {
        if root.childNode(withName: "htFZBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFootingSamplerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZBCloth(on root: SCNNode) {
        if root.childNode(withName: "htFZBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFootingSamplerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZBBase(on root: SCNNode) {
        if root.childNode(withName: "htFZBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFootingSamplerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZBShadow(on root: SCNNode) {
        if root.childNode(withName: "htFZBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFootingSamplerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFootingSamplerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
