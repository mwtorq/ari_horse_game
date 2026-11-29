import SceneKit
import UIKit

/// Soft HT SoftStarlingBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarlingBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBHZBlooms(on: root)
        addBHZStems(on: root)
        addBHZLeaves(on: root)
        addBHZBees(on: root)
        addBHZDew(on: root)
        addBHZGrass(on: root)
        addBHZButterfly(on: root)
        addBHZStone(on: root)
        addBHZSoil(on: root)
        addBHZCloth(on: root)
        addBHZBase(on: root)
        addBHZShadow(on: root)
        polishSoftStarlingBoxMossCrestMaterials(on: root)
    }

    private static func addBHZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBHZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarlingBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHZStems(on root: SCNNode) {
        if root.childNode(withName: "htBHZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarlingBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBHZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarlingBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBHZBees(on root: SCNNode) {
        if root.childNode(withName: "htBHZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarlingBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHZDew(on root: SCNNode) {
        if root.childNode(withName: "htBHZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarlingBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBHZGrass(on root: SCNNode) {
        if root.childNode(withName: "htBHZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarlingBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBHZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBHZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarlingBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHZStone(on root: SCNNode) {
        if root.childNode(withName: "htBHZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarlingBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHZSoil(on root: SCNNode) {
        if root.childNode(withName: "htBHZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStarlingBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHZCloth(on root: SCNNode) {
        if root.childNode(withName: "htBHZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStarlingBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHZBase(on root: SCNNode) {
        if root.childNode(withName: "htBHZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStarlingBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHZShadow(on root: SCNNode) {
        if root.childNode(withName: "htBHZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStarlingBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarlingBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
