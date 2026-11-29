import SceneKit
import UIKit

/// Soft HT SoftHalfChapBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalfChapBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFKRBlooms(on: root)
        addFKRStems(on: root)
        addFKRLeaves(on: root)
        addFKRBees(on: root)
        addFKRDew(on: root)
        addFKRGrass(on: root)
        addFKRButterfly(on: root)
        addFKRStone(on: root)
        addFKRSoil(on: root)
        addFKRCloth(on: root)
        addFKRBase(on: root)
        addFKRShadow(on: root)
        polishSoftHalfChapBarnMossCrestMaterials(on: root)
    }

    private static func addFKRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFKRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKRBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalfChapBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKRStems(on root: SCNNode) {
        if root.childNode(withName: "htFKRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKRStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalfChapBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFKRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKRLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalfChapBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFKRBees(on root: SCNNode) {
        if root.childNode(withName: "htFKRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKRBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalfChapBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKRDew(on root: SCNNode) {
        if root.childNode(withName: "htFKRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKRDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalfChapBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFKRGrass(on root: SCNNode) {
        if root.childNode(withName: "htFKRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKRGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalfChapBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFKRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFKRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKRButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalfChapBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKRStone(on root: SCNNode) {
        if root.childNode(withName: "htFKRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKRStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalfChapBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKRSoil(on root: SCNNode) {
        if root.childNode(withName: "htFKRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKRSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHalfChapBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKRCloth(on root: SCNNode) {
        if root.childNode(withName: "htFKRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKRCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHalfChapBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKRBase(on root: SCNNode) {
        if root.childNode(withName: "htFKRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKRBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHalfChapBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKRShadow(on root: SCNNode) {
        if root.childNode(withName: "htFKRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKRShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHalfChapBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalfChapBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
