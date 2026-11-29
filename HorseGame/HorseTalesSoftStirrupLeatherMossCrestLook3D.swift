import SceneKit
import UIKit

/// Soft HT SoftStirrupLeatherMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupLeatherMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAWBBlooms(on: root)
        addAWBStems(on: root)
        addAWBLeaves(on: root)
        addAWBBees(on: root)
        addAWBDew(on: root)
        addAWBGrass(on: root)
        addAWBButterfly(on: root)
        addAWBStone(on: root)
        addAWBSoil(on: root)
        addAWBCloth(on: root)
        addAWBBase(on: root)
        addAWBShadow(on: root)
        polishSoftStirrupLeatherMossCrestMaterials(on: root)
    }

    private static func addAWBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAWBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWBBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupLeatherMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWBStems(on root: SCNNode) {
        if root.childNode(withName: "htAWBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWBStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupLeatherMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAWBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWBLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupLeatherMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAWBBees(on root: SCNNode) {
        if root.childNode(withName: "htAWBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWBBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupLeatherMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWBDew(on root: SCNNode) {
        if root.childNode(withName: "htAWBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWBDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupLeatherMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAWBGrass(on root: SCNNode) {
        if root.childNode(withName: "htAWBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWBGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupLeatherMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAWBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAWBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWBButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupLeatherMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWBStone(on root: SCNNode) {
        if root.childNode(withName: "htAWBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWBStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupLeatherMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWBSoil(on root: SCNNode) {
        if root.childNode(withName: "htAWBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWBSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStirrupLeatherMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWBCloth(on root: SCNNode) {
        if root.childNode(withName: "htAWBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWBCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStirrupLeatherMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWBBase(on root: SCNNode) {
        if root.childNode(withName: "htAWBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWBBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStirrupLeatherMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWBShadow(on root: SCNNode) {
        if root.childNode(withName: "htAWBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWBShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStirrupLeatherMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupLeatherMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
