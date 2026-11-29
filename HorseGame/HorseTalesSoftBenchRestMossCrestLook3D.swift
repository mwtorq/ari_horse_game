import SceneKit
import UIKit

/// Soft HT SoftBenchRestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBenchRestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHbnBlooms(on: root)
        addHbnStems(on: root)
        addHbnLeaves(on: root)
        addHbnBees(on: root)
        addHbnDew(on: root)
        addHbnGrass(on: root)
        addHbnButterfly(on: root)
        addHbnStone(on: root)
        addHbnSoil(on: root)
        addHbnCloth(on: root)
        addHbnBase(on: root)
        addHbnShadow(on: root)
        polishSoftBenchRestMossCrestMaterials(on: root)
    }

    private static func addHbnBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHbnBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbnBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBenchRestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHbnStems(on root: SCNNode) {
        if root.childNode(withName: "htHbnStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbnStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBenchRestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHbnLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHbnLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbnLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBenchRestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHbnBees(on root: SCNNode) {
        if root.childNode(withName: "htHbnBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbnBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBenchRestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHbnDew(on root: SCNNode) {
        if root.childNode(withName: "htHbnDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbnDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBenchRestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHbnGrass(on root: SCNNode) {
        if root.childNode(withName: "htHbnGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbnGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBenchRestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHbnButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHbnButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbnButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBenchRestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHbnStone(on root: SCNNode) {
        if root.childNode(withName: "htHbnStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbnStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBenchRestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHbnSoil(on root: SCNNode) {
        if root.childNode(withName: "htHbnSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbnSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBenchRestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHbnCloth(on root: SCNNode) {
        if root.childNode(withName: "htHbnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbnCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBenchRestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHbnBase(on root: SCNNode) {
        if root.childNode(withName: "htHbnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbnBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBenchRestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHbnShadow(on root: SCNNode) {
        if root.childNode(withName: "htHbnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbnShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBenchRestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBenchRestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
