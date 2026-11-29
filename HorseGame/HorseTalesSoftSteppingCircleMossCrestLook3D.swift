import SceneKit
import UIKit

/// Soft HT SoftSteppingCircleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSteppingCircleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAQFBlooms(on: root)
        addAQFStems(on: root)
        addAQFLeaves(on: root)
        addAQFBees(on: root)
        addAQFDew(on: root)
        addAQFGrass(on: root)
        addAQFButterfly(on: root)
        addAQFStone(on: root)
        addAQFSoil(on: root)
        addAQFCloth(on: root)
        addAQFBase(on: root)
        addAQFShadow(on: root)
        polishSoftSteppingCircleMossCrestMaterials(on: root)
    }

    private static func addAQFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAQFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQFBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSteppingCircleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQFStems(on root: SCNNode) {
        if root.childNode(withName: "htAQFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQFStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSteppingCircleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAQFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQFLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSteppingCircleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAQFBees(on root: SCNNode) {
        if root.childNode(withName: "htAQFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQFBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSteppingCircleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQFDew(on root: SCNNode) {
        if root.childNode(withName: "htAQFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQFDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSteppingCircleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAQFGrass(on root: SCNNode) {
        if root.childNode(withName: "htAQFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQFGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSteppingCircleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAQFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAQFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQFButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSteppingCircleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQFStone(on root: SCNNode) {
        if root.childNode(withName: "htAQFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQFStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSteppingCircleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQFSoil(on root: SCNNode) {
        if root.childNode(withName: "htAQFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQFSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSteppingCircleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQFCloth(on root: SCNNode) {
        if root.childNode(withName: "htAQFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQFCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSteppingCircleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQFBase(on root: SCNNode) {
        if root.childNode(withName: "htAQFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQFBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSteppingCircleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQFShadow(on root: SCNNode) {
        if root.childNode(withName: "htAQFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQFShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSteppingCircleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSteppingCircleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
