import SceneKit
import UIKit

/// Soft HT SoftStrapSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrapSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKNQBlooms(on: root)
        addKNQStems(on: root)
        addKNQLeaves(on: root)
        addKNQBees(on: root)
        addKNQDew(on: root)
        addKNQGrass(on: root)
        addKNQButterfly(on: root)
        addKNQStone(on: root)
        addKNQSoil(on: root)
        addKNQCloth(on: root)
        addKNQBase(on: root)
        addKNQShadow(on: root)
        polishSoftStrapSprayMossCrestMaterials(on: root)
    }

    private static func addKNQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKNQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrapSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNQStems(on root: SCNNode) {
        if root.childNode(withName: "htKNQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrapSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKNQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrapSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKNQBees(on root: SCNNode) {
        if root.childNode(withName: "htKNQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrapSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNQDew(on root: SCNNode) {
        if root.childNode(withName: "htKNQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrapSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKNQGrass(on root: SCNNode) {
        if root.childNode(withName: "htKNQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrapSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKNQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKNQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrapSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNQStone(on root: SCNNode) {
        if root.childNode(withName: "htKNQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrapSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNQSoil(on root: SCNNode) {
        if root.childNode(withName: "htKNQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStrapSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNQCloth(on root: SCNNode) {
        if root.childNode(withName: "htKNQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStrapSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNQBase(on root: SCNNode) {
        if root.childNode(withName: "htKNQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStrapSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNQShadow(on root: SCNNode) {
        if root.childNode(withName: "htKNQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStrapSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrapSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
