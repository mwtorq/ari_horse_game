import SceneKit
import UIKit

/// Soft HT SoftWheelerBarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWheelerBarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBXLBlooms(on: root)
        addBXLStems(on: root)
        addBXLLeaves(on: root)
        addBXLBees(on: root)
        addBXLDew(on: root)
        addBXLGrass(on: root)
        addBXLButterfly(on: root)
        addBXLStone(on: root)
        addBXLSoil(on: root)
        addBXLCloth(on: root)
        addBXLBase(on: root)
        addBXLShadow(on: root)
        polishSoftWheelerBarMossCrestMaterials(on: root)
    }

    private static func addBXLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBXLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXLBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWheelerBarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXLStems(on root: SCNNode) {
        if root.childNode(withName: "htBXLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXLStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWheelerBarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBXLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXLLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWheelerBarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBXLBees(on root: SCNNode) {
        if root.childNode(withName: "htBXLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXLBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWheelerBarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXLDew(on root: SCNNode) {
        if root.childNode(withName: "htBXLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXLDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWheelerBarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBXLGrass(on root: SCNNode) {
        if root.childNode(withName: "htBXLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXLGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWheelerBarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBXLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBXLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXLButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWheelerBarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXLStone(on root: SCNNode) {
        if root.childNode(withName: "htBXLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXLStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWheelerBarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXLSoil(on root: SCNNode) {
        if root.childNode(withName: "htBXLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXLSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWheelerBarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXLCloth(on root: SCNNode) {
        if root.childNode(withName: "htBXLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXLCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWheelerBarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXLBase(on root: SCNNode) {
        if root.childNode(withName: "htBXLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXLBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWheelerBarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXLShadow(on root: SCNNode) {
        if root.childNode(withName: "htBXLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXLShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWheelerBarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWheelerBarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
