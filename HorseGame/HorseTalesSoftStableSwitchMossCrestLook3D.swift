import SceneKit
import UIKit

/// Soft HT SoftStableSwitchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableSwitchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGSFBlooms(on: root)
        addGSFStems(on: root)
        addGSFLeaves(on: root)
        addGSFBees(on: root)
        addGSFDew(on: root)
        addGSFGrass(on: root)
        addGSFButterfly(on: root)
        addGSFStone(on: root)
        addGSFSoil(on: root)
        addGSFCloth(on: root)
        addGSFBase(on: root)
        addGSFShadow(on: root)
        polishSoftStableSwitchMossCrestMaterials(on: root)
    }

    private static func addGSFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGSFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSFBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableSwitchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSFStems(on root: SCNNode) {
        if root.childNode(withName: "htGSFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSFStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableSwitchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGSFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSFLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableSwitchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGSFBees(on root: SCNNode) {
        if root.childNode(withName: "htGSFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSFBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableSwitchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSFDew(on root: SCNNode) {
        if root.childNode(withName: "htGSFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSFDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableSwitchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGSFGrass(on root: SCNNode) {
        if root.childNode(withName: "htGSFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSFGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableSwitchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGSFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGSFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSFButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableSwitchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSFStone(on root: SCNNode) {
        if root.childNode(withName: "htGSFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSFStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableSwitchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSFSoil(on root: SCNNode) {
        if root.childNode(withName: "htGSFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSFSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStableSwitchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSFCloth(on root: SCNNode) {
        if root.childNode(withName: "htGSFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSFCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStableSwitchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSFBase(on root: SCNNode) {
        if root.childNode(withName: "htGSFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSFBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStableSwitchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSFShadow(on root: SCNNode) {
        if root.childNode(withName: "htGSFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSFShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStableSwitchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableSwitchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
