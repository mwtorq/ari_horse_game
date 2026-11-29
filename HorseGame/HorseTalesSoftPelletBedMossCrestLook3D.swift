import SceneKit
import UIKit

/// Soft HT SoftPelletBedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPelletBedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAUMBlooms(on: root)
        addAUMStems(on: root)
        addAUMLeaves(on: root)
        addAUMBees(on: root)
        addAUMDew(on: root)
        addAUMGrass(on: root)
        addAUMButterfly(on: root)
        addAUMStone(on: root)
        addAUMSoil(on: root)
        addAUMCloth(on: root)
        addAUMBase(on: root)
        addAUMShadow(on: root)
        polishSoftPelletBedMossCrestMaterials(on: root)
    }

    private static func addAUMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAUMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUMBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPelletBedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUMStems(on root: SCNNode) {
        if root.childNode(withName: "htAUMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUMStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPelletBedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAUMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUMLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPelletBedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAUMBees(on root: SCNNode) {
        if root.childNode(withName: "htAUMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUMBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPelletBedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUMDew(on root: SCNNode) {
        if root.childNode(withName: "htAUMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUMDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPelletBedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAUMGrass(on root: SCNNode) {
        if root.childNode(withName: "htAUMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUMGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPelletBedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAUMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAUMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUMButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPelletBedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUMStone(on root: SCNNode) {
        if root.childNode(withName: "htAUMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUMStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPelletBedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUMSoil(on root: SCNNode) {
        if root.childNode(withName: "htAUMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUMSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPelletBedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUMCloth(on root: SCNNode) {
        if root.childNode(withName: "htAUMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUMCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPelletBedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUMBase(on root: SCNNode) {
        if root.childNode(withName: "htAUMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUMBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPelletBedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUMShadow(on root: SCNNode) {
        if root.childNode(withName: "htAUMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUMShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPelletBedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPelletBedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
