import SceneKit
import UIKit

/// Soft HT SoftPassionflowerCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPassionflowerCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPsgBlooms(on: root)
        addPsgStems(on: root)
        addPsgLeaves(on: root)
        addPsgBees(on: root)
        addPsgDew(on: root)
        addPsgGrass(on: root)
        addPsgButterfly(on: root)
        addPsgStone(on: root)
        addPsgSoil(on: root)
        addPsgCloth(on: root)
        addPsgBase(on: root)
        addPsgShadow(on: root)
        polishSoftPassionflowerCrestMaterials(on: root)
    }

    private static func addPsgBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPsgBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsgBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPassionflowerCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPsgStems(on root: SCNNode) {
        if root.childNode(withName: "htPsgStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsgStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPassionflowerCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPsgLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPsgLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsgLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPassionflowerCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPsgBees(on root: SCNNode) {
        if root.childNode(withName: "htPsgBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsgBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPassionflowerCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPsgDew(on root: SCNNode) {
        if root.childNode(withName: "htPsgDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsgDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPassionflowerCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPsgGrass(on root: SCNNode) {
        if root.childNode(withName: "htPsgGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsgGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPassionflowerCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPsgButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPsgButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsgButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPassionflowerCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPsgStone(on root: SCNNode) {
        if root.childNode(withName: "htPsgStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsgStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPassionflowerCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPsgSoil(on root: SCNNode) {
        if root.childNode(withName: "htPsgSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsgSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPassionflowerCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPsgCloth(on root: SCNNode) {
        if root.childNode(withName: "htPsgCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsgCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPassionflowerCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPsgBase(on root: SCNNode) {
        if root.childNode(withName: "htPsgBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsgBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPassionflowerCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPsgShadow(on root: SCNNode) {
        if root.childNode(withName: "htPsgShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsgShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPassionflowerCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPassionflowerCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
