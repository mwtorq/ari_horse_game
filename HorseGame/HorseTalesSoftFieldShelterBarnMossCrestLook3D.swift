import SceneKit
import UIKit

/// Soft HT SoftFieldShelterBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFieldShelterBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFYFBlooms(on: root)
        addFYFStems(on: root)
        addFYFLeaves(on: root)
        addFYFBees(on: root)
        addFYFDew(on: root)
        addFYFGrass(on: root)
        addFYFButterfly(on: root)
        addFYFStone(on: root)
        addFYFSoil(on: root)
        addFYFCloth(on: root)
        addFYFBase(on: root)
        addFYFShadow(on: root)
        polishSoftFieldShelterBarnMossCrestMaterials(on: root)
    }

    private static func addFYFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFYFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYFBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softFieldShelterBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYFStems(on root: SCNNode) {
        if root.childNode(withName: "htFYFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYFStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softFieldShelterBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFYFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYFLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softFieldShelterBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFYFBees(on root: SCNNode) {
        if root.childNode(withName: "htFYFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYFBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softFieldShelterBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYFDew(on root: SCNNode) {
        if root.childNode(withName: "htFYFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYFDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softFieldShelterBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFYFGrass(on root: SCNNode) {
        if root.childNode(withName: "htFYFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYFGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softFieldShelterBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFYFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFYFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYFButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softFieldShelterBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYFStone(on root: SCNNode) {
        if root.childNode(withName: "htFYFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYFStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softFieldShelterBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYFSoil(on root: SCNNode) {
        if root.childNode(withName: "htFYFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYFSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFieldShelterBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYFCloth(on root: SCNNode) {
        if root.childNode(withName: "htFYFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYFCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFieldShelterBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYFBase(on root: SCNNode) {
        if root.childNode(withName: "htFYFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYFBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFieldShelterBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYFShadow(on root: SCNNode) {
        if root.childNode(withName: "htFYFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYFShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFieldShelterBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFieldShelterBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
