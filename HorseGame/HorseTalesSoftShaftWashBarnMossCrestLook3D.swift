import SceneKit
import UIKit

/// Soft HT SoftShaftWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShaftWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKGQBlooms(on: root)
        addKGQStems(on: root)
        addKGQLeaves(on: root)
        addKGQBees(on: root)
        addKGQDew(on: root)
        addKGQGrass(on: root)
        addKGQButterfly(on: root)
        addKGQStone(on: root)
        addKGQSoil(on: root)
        addKGQCloth(on: root)
        addKGQBase(on: root)
        addKGQShadow(on: root)
        polishSoftShaftWashBarnMossCrestMaterials(on: root)
    }

    private static func addKGQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKGQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softShaftWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGQStems(on root: SCNNode) {
        if root.childNode(withName: "htKGQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softShaftWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKGQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softShaftWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKGQBees(on root: SCNNode) {
        if root.childNode(withName: "htKGQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softShaftWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGQDew(on root: SCNNode) {
        if root.childNode(withName: "htKGQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softShaftWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKGQGrass(on root: SCNNode) {
        if root.childNode(withName: "htKGQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softShaftWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKGQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKGQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softShaftWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGQStone(on root: SCNNode) {
        if root.childNode(withName: "htKGQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softShaftWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGQSoil(on root: SCNNode) {
        if root.childNode(withName: "htKGQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShaftWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGQCloth(on root: SCNNode) {
        if root.childNode(withName: "htKGQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShaftWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGQBase(on root: SCNNode) {
        if root.childNode(withName: "htKGQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShaftWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGQShadow(on root: SCNNode) {
        if root.childNode(withName: "htKGQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShaftWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShaftWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
