import SceneKit
import UIKit

/// Soft HT SoftEinkornberryCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEinkornberryCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMkkBlooms(on: root)
        addMkkStems(on: root)
        addMkkLeaves(on: root)
        addMkkBees(on: root)
        addMkkDew(on: root)
        addMkkGrass(on: root)
        addMkkButterfly(on: root)
        addMkkStone(on: root)
        addMkkSoil(on: root)
        addMkkCloth(on: root)
        addMkkBase(on: root)
        addMkkShadow(on: root)
        polishSoftEinkornberryCrestMaterials(on: root)
    }

    private static func addMkkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMkkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkkBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softEinkornberryCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMkkStems(on root: SCNNode) {
        if root.childNode(withName: "htMkkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkkStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softEinkornberryCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMkkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMkkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkkLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softEinkornberryCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMkkBees(on root: SCNNode) {
        if root.childNode(withName: "htMkkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkkBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softEinkornberryCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMkkDew(on root: SCNNode) {
        if root.childNode(withName: "htMkkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkkDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softEinkornberryCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMkkGrass(on root: SCNNode) {
        if root.childNode(withName: "htMkkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkkGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softEinkornberryCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMkkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMkkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkkButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softEinkornberryCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMkkStone(on root: SCNNode) {
        if root.childNode(withName: "htMkkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkkStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softEinkornberryCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMkkSoil(on root: SCNNode) {
        if root.childNode(withName: "htMkkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkkSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEinkornberryCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMkkCloth(on root: SCNNode) {
        if root.childNode(withName: "htMkkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkkCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEinkornberryCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMkkBase(on root: SCNNode) {
        if root.childNode(withName: "htMkkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkkBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEinkornberryCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMkkShadow(on root: SCNNode) {
        if root.childNode(withName: "htMkkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkkShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEinkornberryCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEinkornberryCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
