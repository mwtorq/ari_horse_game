import SceneKit
import UIKit

/// Soft HT SoftGloveRidingBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGloveRidingBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFKUBlooms(on: root)
        addFKUStems(on: root)
        addFKULeaves(on: root)
        addFKUBees(on: root)
        addFKUDew(on: root)
        addFKUGrass(on: root)
        addFKUButterfly(on: root)
        addFKUStone(on: root)
        addFKUSoil(on: root)
        addFKUCloth(on: root)
        addFKUBase(on: root)
        addFKUShadow(on: root)
        polishSoftGloveRidingBarnMossCrestMaterials(on: root)
    }

    private static func addFKUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFKUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGloveRidingBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKUStems(on root: SCNNode) {
        if root.childNode(withName: "htFKUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGloveRidingBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKULeaves(on root: SCNNode) {
        if root.childNode(withName: "htFKULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGloveRidingBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFKUBees(on root: SCNNode) {
        if root.childNode(withName: "htFKUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGloveRidingBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKUDew(on root: SCNNode) {
        if root.childNode(withName: "htFKUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGloveRidingBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFKUGrass(on root: SCNNode) {
        if root.childNode(withName: "htFKUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGloveRidingBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFKUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFKUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGloveRidingBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKUStone(on root: SCNNode) {
        if root.childNode(withName: "htFKUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGloveRidingBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKUSoil(on root: SCNNode) {
        if root.childNode(withName: "htFKUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGloveRidingBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKUCloth(on root: SCNNode) {
        if root.childNode(withName: "htFKUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGloveRidingBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKUBase(on root: SCNNode) {
        if root.childNode(withName: "htFKUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGloveRidingBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKUShadow(on root: SCNNode) {
        if root.childNode(withName: "htFKUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGloveRidingBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGloveRidingBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
