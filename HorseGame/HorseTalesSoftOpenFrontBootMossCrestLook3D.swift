import SceneKit
import UIKit

/// Soft HT SoftOpenFrontBootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOpenFrontBootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFBWBlooms(on: root)
        addFBWStems(on: root)
        addFBWLeaves(on: root)
        addFBWBees(on: root)
        addFBWDew(on: root)
        addFBWGrass(on: root)
        addFBWButterfly(on: root)
        addFBWStone(on: root)
        addFBWSoil(on: root)
        addFBWCloth(on: root)
        addFBWBase(on: root)
        addFBWShadow(on: root)
        polishSoftOpenFrontBootMossCrestMaterials(on: root)
    }

    private static func addFBWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFBWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBWBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softOpenFrontBootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBWStems(on root: SCNNode) {
        if root.childNode(withName: "htFBWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBWStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softOpenFrontBootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFBWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBWLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softOpenFrontBootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFBWBees(on root: SCNNode) {
        if root.childNode(withName: "htFBWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBWBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softOpenFrontBootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBWDew(on root: SCNNode) {
        if root.childNode(withName: "htFBWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBWDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softOpenFrontBootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFBWGrass(on root: SCNNode) {
        if root.childNode(withName: "htFBWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBWGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softOpenFrontBootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFBWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFBWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBWButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softOpenFrontBootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBWStone(on root: SCNNode) {
        if root.childNode(withName: "htFBWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBWStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softOpenFrontBootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBWSoil(on root: SCNNode) {
        if root.childNode(withName: "htFBWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBWSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOpenFrontBootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBWCloth(on root: SCNNode) {
        if root.childNode(withName: "htFBWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBWCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOpenFrontBootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBWBase(on root: SCNNode) {
        if root.childNode(withName: "htFBWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBWBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOpenFrontBootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBWShadow(on root: SCNNode) {
        if root.childNode(withName: "htFBWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBWShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOpenFrontBootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOpenFrontBootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
