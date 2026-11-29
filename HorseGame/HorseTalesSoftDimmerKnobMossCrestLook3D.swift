import SceneKit
import UIKit

/// Soft HT SoftDimmerKnobMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDimmerKnobMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEARBlooms(on: root)
        addEARStems(on: root)
        addEARLeaves(on: root)
        addEARBees(on: root)
        addEARDew(on: root)
        addEARGrass(on: root)
        addEARButterfly(on: root)
        addEARStone(on: root)
        addEARSoil(on: root)
        addEARCloth(on: root)
        addEARBase(on: root)
        addEARShadow(on: root)
        polishSoftDimmerKnobMossCrestMaterials(on: root)
    }

    private static func addEARBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEARBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEARBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDimmerKnobMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEARStems(on root: SCNNode) {
        if root.childNode(withName: "htEARStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEARStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDimmerKnobMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEARLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEARLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEARLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDimmerKnobMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEARBees(on root: SCNNode) {
        if root.childNode(withName: "htEARBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEARBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDimmerKnobMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEARDew(on root: SCNNode) {
        if root.childNode(withName: "htEARDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEARDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDimmerKnobMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEARGrass(on root: SCNNode) {
        if root.childNode(withName: "htEARGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEARGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDimmerKnobMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEARButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEARButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEARButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDimmerKnobMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEARStone(on root: SCNNode) {
        if root.childNode(withName: "htEARStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEARStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDimmerKnobMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEARSoil(on root: SCNNode) {
        if root.childNode(withName: "htEARSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEARSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDimmerKnobMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEARCloth(on root: SCNNode) {
        if root.childNode(withName: "htEARCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEARCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDimmerKnobMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEARBase(on root: SCNNode) {
        if root.childNode(withName: "htEARBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEARBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDimmerKnobMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEARShadow(on root: SCNNode) {
        if root.childNode(withName: "htEARShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEARShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDimmerKnobMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDimmerKnobMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
