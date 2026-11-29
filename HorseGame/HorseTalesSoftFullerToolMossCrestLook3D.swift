import SceneKit
import UIKit

/// Soft HT SoftFullerToolMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFullerToolMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEYEBlooms(on: root)
        addEYEStems(on: root)
        addEYELeaves(on: root)
        addEYEBees(on: root)
        addEYEDew(on: root)
        addEYEGrass(on: root)
        addEYEButterfly(on: root)
        addEYEStone(on: root)
        addEYESoil(on: root)
        addEYECloth(on: root)
        addEYEBase(on: root)
        addEYEShadow(on: root)
        polishSoftFullerToolMossCrestMaterials(on: root)
    }

    private static func addEYEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEYEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYEBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFullerToolMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYEStems(on root: SCNNode) {
        if root.childNode(withName: "htEYEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYEStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFullerToolMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYELeaves(on root: SCNNode) {
        if root.childNode(withName: "htEYELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFullerToolMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEYEBees(on root: SCNNode) {
        if root.childNode(withName: "htEYEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYEBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFullerToolMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYEDew(on root: SCNNode) {
        if root.childNode(withName: "htEYEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYEDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFullerToolMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEYEGrass(on root: SCNNode) {
        if root.childNode(withName: "htEYEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYEGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFullerToolMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEYEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEYEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYEButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFullerToolMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYEStone(on root: SCNNode) {
        if root.childNode(withName: "htEYEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYEStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFullerToolMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYESoil(on root: SCNNode) {
        if root.childNode(withName: "htEYESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFullerToolMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYECloth(on root: SCNNode) {
        if root.childNode(withName: "htEYECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFullerToolMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYEBase(on root: SCNNode) {
        if root.childNode(withName: "htEYEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYEBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFullerToolMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYEShadow(on root: SCNNode) {
        if root.childNode(withName: "htEYEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYEShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFullerToolMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFullerToolMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
