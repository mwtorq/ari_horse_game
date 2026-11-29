import SceneKit
import UIKit

/// Soft HT SoftTripleBarBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTripleBarBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFNUBlooms(on: root)
        addFNUStems(on: root)
        addFNULeaves(on: root)
        addFNUBees(on: root)
        addFNUDew(on: root)
        addFNUGrass(on: root)
        addFNUButterfly(on: root)
        addFNUStone(on: root)
        addFNUSoil(on: root)
        addFNUCloth(on: root)
        addFNUBase(on: root)
        addFNUShadow(on: root)
        polishSoftTripleBarBarnMossCrestMaterials(on: root)
    }

    private static func addFNUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFNUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTripleBarBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNUStems(on root: SCNNode) {
        if root.childNode(withName: "htFNUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTripleBarBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNULeaves(on root: SCNNode) {
        if root.childNode(withName: "htFNULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTripleBarBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFNUBees(on root: SCNNode) {
        if root.childNode(withName: "htFNUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTripleBarBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNUDew(on root: SCNNode) {
        if root.childNode(withName: "htFNUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTripleBarBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFNUGrass(on root: SCNNode) {
        if root.childNode(withName: "htFNUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTripleBarBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFNUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFNUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTripleBarBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNUStone(on root: SCNNode) {
        if root.childNode(withName: "htFNUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTripleBarBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNUSoil(on root: SCNNode) {
        if root.childNode(withName: "htFNUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTripleBarBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNUCloth(on root: SCNNode) {
        if root.childNode(withName: "htFNUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTripleBarBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNUBase(on root: SCNNode) {
        if root.childNode(withName: "htFNUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTripleBarBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNUShadow(on root: SCNNode) {
        if root.childNode(withName: "htFNUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTripleBarBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTripleBarBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
