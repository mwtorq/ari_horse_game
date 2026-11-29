import SceneKit
import UIKit

/// Soft HT SoftBenchSanderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBenchSanderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDJHBlooms(on: root)
        addDJHStems(on: root)
        addDJHLeaves(on: root)
        addDJHBees(on: root)
        addDJHDew(on: root)
        addDJHGrass(on: root)
        addDJHButterfly(on: root)
        addDJHStone(on: root)
        addDJHSoil(on: root)
        addDJHCloth(on: root)
        addDJHBase(on: root)
        addDJHShadow(on: root)
        polishSoftBenchSanderMossCrestMaterials(on: root)
    }

    private static func addDJHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDJHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJHBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBenchSanderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJHStems(on root: SCNNode) {
        if root.childNode(withName: "htDJHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJHStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBenchSanderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDJHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJHLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBenchSanderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDJHBees(on root: SCNNode) {
        if root.childNode(withName: "htDJHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJHBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBenchSanderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJHDew(on root: SCNNode) {
        if root.childNode(withName: "htDJHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJHDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBenchSanderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDJHGrass(on root: SCNNode) {
        if root.childNode(withName: "htDJHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJHGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBenchSanderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDJHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDJHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJHButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBenchSanderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJHStone(on root: SCNNode) {
        if root.childNode(withName: "htDJHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJHStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBenchSanderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJHSoil(on root: SCNNode) {
        if root.childNode(withName: "htDJHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJHSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBenchSanderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJHCloth(on root: SCNNode) {
        if root.childNode(withName: "htDJHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJHCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBenchSanderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJHBase(on root: SCNNode) {
        if root.childNode(withName: "htDJHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJHBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBenchSanderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJHShadow(on root: SCNNode) {
        if root.childNode(withName: "htDJHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJHShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBenchSanderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBenchSanderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
