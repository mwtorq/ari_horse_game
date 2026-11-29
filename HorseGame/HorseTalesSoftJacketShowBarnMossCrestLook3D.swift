import SceneKit
import UIKit

/// Soft HT SoftJacketShowBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJacketShowBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIIQBlooms(on: root)
        addIIQStems(on: root)
        addIIQLeaves(on: root)
        addIIQBees(on: root)
        addIIQDew(on: root)
        addIIQGrass(on: root)
        addIIQButterfly(on: root)
        addIIQStone(on: root)
        addIIQSoil(on: root)
        addIIQCloth(on: root)
        addIIQBase(on: root)
        addIIQShadow(on: root)
        polishSoftJacketShowBarnMossCrestMaterials(on: root)
    }

    private static func addIIQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIIQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softJacketShowBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIQStems(on root: SCNNode) {
        if root.childNode(withName: "htIIQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softJacketShowBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIIQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIIQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softJacketShowBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIIQBees(on root: SCNNode) {
        if root.childNode(withName: "htIIQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softJacketShowBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIQDew(on root: SCNNode) {
        if root.childNode(withName: "htIIQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softJacketShowBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIIQGrass(on root: SCNNode) {
        if root.childNode(withName: "htIIQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softJacketShowBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIIQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIIQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softJacketShowBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIQStone(on root: SCNNode) {
        if root.childNode(withName: "htIIQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softJacketShowBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIIQSoil(on root: SCNNode) {
        if root.childNode(withName: "htIIQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJacketShowBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIQCloth(on root: SCNNode) {
        if root.childNode(withName: "htIIQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJacketShowBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIQBase(on root: SCNNode) {
        if root.childNode(withName: "htIIQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJacketShowBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIQShadow(on root: SCNNode) {
        if root.childNode(withName: "htIIQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJacketShowBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJacketShowBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
