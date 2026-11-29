import SceneKit
import UIKit

/// Soft HT SoftBreechesSeamBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreechesSeamBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIHQBlooms(on: root)
        addIHQStems(on: root)
        addIHQLeaves(on: root)
        addIHQBees(on: root)
        addIHQDew(on: root)
        addIHQGrass(on: root)
        addIHQButterfly(on: root)
        addIHQStone(on: root)
        addIHQSoil(on: root)
        addIHQCloth(on: root)
        addIHQBase(on: root)
        addIHQShadow(on: root)
        polishSoftBreechesSeamBarnMossCrestMaterials(on: root)
    }

    private static func addIHQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIHQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreechesSeamBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHQStems(on root: SCNNode) {
        if root.childNode(withName: "htIHQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreechesSeamBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIHQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreechesSeamBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIHQBees(on root: SCNNode) {
        if root.childNode(withName: "htIHQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreechesSeamBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHQDew(on root: SCNNode) {
        if root.childNode(withName: "htIHQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreechesSeamBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIHQGrass(on root: SCNNode) {
        if root.childNode(withName: "htIHQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreechesSeamBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIHQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIHQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreechesSeamBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHQStone(on root: SCNNode) {
        if root.childNode(withName: "htIHQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreechesSeamBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHQSoil(on root: SCNNode) {
        if root.childNode(withName: "htIHQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBreechesSeamBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHQCloth(on root: SCNNode) {
        if root.childNode(withName: "htIHQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBreechesSeamBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHQBase(on root: SCNNode) {
        if root.childNode(withName: "htIHQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBreechesSeamBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHQShadow(on root: SCNNode) {
        if root.childNode(withName: "htIHQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBreechesSeamBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreechesSeamBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
