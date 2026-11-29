import SceneKit
import UIKit

/// Soft HT SoftProbioticTubMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftProbioticTubMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBSYBlooms(on: root)
        addBSYStems(on: root)
        addBSYLeaves(on: root)
        addBSYBees(on: root)
        addBSYDew(on: root)
        addBSYGrass(on: root)
        addBSYButterfly(on: root)
        addBSYStone(on: root)
        addBSYSoil(on: root)
        addBSYCloth(on: root)
        addBSYBase(on: root)
        addBSYShadow(on: root)
        polishSoftProbioticTubMossCrestMaterials(on: root)
    }

    private static func addBSYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBSYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softProbioticTubMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSYStems(on root: SCNNode) {
        if root.childNode(withName: "htBSYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softProbioticTubMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBSYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softProbioticTubMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBSYBees(on root: SCNNode) {
        if root.childNode(withName: "htBSYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softProbioticTubMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSYDew(on root: SCNNode) {
        if root.childNode(withName: "htBSYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softProbioticTubMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBSYGrass(on root: SCNNode) {
        if root.childNode(withName: "htBSYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softProbioticTubMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBSYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBSYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softProbioticTubMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSYStone(on root: SCNNode) {
        if root.childNode(withName: "htBSYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softProbioticTubMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSYSoil(on root: SCNNode) {
        if root.childNode(withName: "htBSYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softProbioticTubMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSYCloth(on root: SCNNode) {
        if root.childNode(withName: "htBSYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softProbioticTubMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSYBase(on root: SCNNode) {
        if root.childNode(withName: "htBSYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softProbioticTubMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSYShadow(on root: SCNNode) {
        if root.childNode(withName: "htBSYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softProbioticTubMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftProbioticTubMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
