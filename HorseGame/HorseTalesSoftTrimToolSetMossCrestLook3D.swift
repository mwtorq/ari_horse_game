import SceneKit
import UIKit

/// Soft HT SoftTrimToolSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrimToolSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addESQBlooms(on: root)
        addESQStems(on: root)
        addESQLeaves(on: root)
        addESQBees(on: root)
        addESQDew(on: root)
        addESQGrass(on: root)
        addESQButterfly(on: root)
        addESQStone(on: root)
        addESQSoil(on: root)
        addESQCloth(on: root)
        addESQBase(on: root)
        addESQShadow(on: root)
        polishSoftTrimToolSetMossCrestMaterials(on: root)
    }

    private static func addESQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htESQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrimToolSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESQStems(on root: SCNNode) {
        if root.childNode(withName: "htESQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrimToolSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htESQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrimToolSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addESQBees(on root: SCNNode) {
        if root.childNode(withName: "htESQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrimToolSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESQDew(on root: SCNNode) {
        if root.childNode(withName: "htESQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrimToolSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addESQGrass(on root: SCNNode) {
        if root.childNode(withName: "htESQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrimToolSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addESQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htESQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrimToolSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESQStone(on root: SCNNode) {
        if root.childNode(withName: "htESQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrimToolSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESQSoil(on root: SCNNode) {
        if root.childNode(withName: "htESQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrimToolSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESQCloth(on root: SCNNode) {
        if root.childNode(withName: "htESQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrimToolSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESQBase(on root: SCNNode) {
        if root.childNode(withName: "htESQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrimToolSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESQShadow(on root: SCNNode) {
        if root.childNode(withName: "htESQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrimToolSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrimToolSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
