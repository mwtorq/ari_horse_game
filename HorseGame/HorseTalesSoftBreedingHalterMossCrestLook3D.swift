import SceneKit
import UIKit

/// Soft HT SoftBreedingHalterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreedingHalterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFZFBlooms(on: root)
        addFZFStems(on: root)
        addFZFLeaves(on: root)
        addFZFBees(on: root)
        addFZFDew(on: root)
        addFZFGrass(on: root)
        addFZFButterfly(on: root)
        addFZFStone(on: root)
        addFZFSoil(on: root)
        addFZFCloth(on: root)
        addFZFBase(on: root)
        addFZFShadow(on: root)
        polishSoftBreedingHalterMossCrestMaterials(on: root)
    }

    private static func addFZFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFZFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZFBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreedingHalterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZFStems(on root: SCNNode) {
        if root.childNode(withName: "htFZFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZFStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreedingHalterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFZFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZFLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreedingHalterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFZFBees(on root: SCNNode) {
        if root.childNode(withName: "htFZFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZFBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreedingHalterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZFDew(on root: SCNNode) {
        if root.childNode(withName: "htFZFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZFDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreedingHalterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFZFGrass(on root: SCNNode) {
        if root.childNode(withName: "htFZFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZFGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreedingHalterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFZFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFZFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZFButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreedingHalterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZFStone(on root: SCNNode) {
        if root.childNode(withName: "htFZFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZFStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreedingHalterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZFSoil(on root: SCNNode) {
        if root.childNode(withName: "htFZFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZFSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBreedingHalterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZFCloth(on root: SCNNode) {
        if root.childNode(withName: "htFZFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZFCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBreedingHalterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZFBase(on root: SCNNode) {
        if root.childNode(withName: "htFZFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZFBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBreedingHalterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZFShadow(on root: SCNNode) {
        if root.childNode(withName: "htFZFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZFShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBreedingHalterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreedingHalterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
