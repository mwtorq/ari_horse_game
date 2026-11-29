import SceneKit
import UIKit

/// Soft HT SoftThickspikeWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThickspikeWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTswBlooms(on: root)
        addTswStems(on: root)
        addTswLeaves(on: root)
        addTswBees(on: root)
        addTswDew(on: root)
        addTswGrass(on: root)
        addTswButterfly(on: root)
        addTswStone(on: root)
        addTswSoil(on: root)
        addTswCloth(on: root)
        addTswBase(on: root)
        addTswShadow(on: root)
        polishSoftThickspikeWheatCrestMaterials(on: root)
    }

    private static func addTswBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTswBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTswBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softThickspikeWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTswStems(on root: SCNNode) {
        if root.childNode(withName: "htTswStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTswStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softThickspikeWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTswLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTswLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTswLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softThickspikeWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTswBees(on root: SCNNode) {
        if root.childNode(withName: "htTswBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTswBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softThickspikeWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTswDew(on root: SCNNode) {
        if root.childNode(withName: "htTswDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTswDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softThickspikeWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTswGrass(on root: SCNNode) {
        if root.childNode(withName: "htTswGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTswGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softThickspikeWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTswButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTswButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTswButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softThickspikeWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTswStone(on root: SCNNode) {
        if root.childNode(withName: "htTswStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTswStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softThickspikeWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTswSoil(on root: SCNNode) {
        if root.childNode(withName: "htTswSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTswSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softThickspikeWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTswCloth(on root: SCNNode) {
        if root.childNode(withName: "htTswCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTswCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softThickspikeWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTswBase(on root: SCNNode) {
        if root.childNode(withName: "htTswBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTswBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softThickspikeWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTswShadow(on root: SCNNode) {
        if root.childNode(withName: "htTswShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTswShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softThickspikeWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThickspikeWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
