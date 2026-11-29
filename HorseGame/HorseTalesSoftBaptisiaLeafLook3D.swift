import SceneKit
import UIKit

/// Soft HT SoftBaptisiaLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBaptisiaLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addBplBlooms(on: root)
        addBplStems(on: root)
        addBplLeaves(on: root)
        addBplBees(on: root)
        addBplDew(on: root)
        addBplGrass(on: root)
        addBplButterfly(on: root)
        addBplStone(on: root)
        addBplSoil(on: root)
        addBplCloth(on: root)
        addBplBase(on: root)
        addBplShadow(on: root)
        polishSoftBaptisiaLeafMaterials(on: root)
    }

    private static func addBplBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBplBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBplBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBaptisiaLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.52 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBplStems(on root: SCNNode) {
        if root.childNode(withName: "htBplStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBplStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBaptisiaLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.52 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBplLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBplLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBplLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBaptisiaLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.47)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBplBees(on root: SCNNode) {
        if root.childNode(withName: "htBplBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBplBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBaptisiaLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.62)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBplDew(on root: SCNNode) {
        if root.childNode(withName: "htBplDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBplDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBaptisiaLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.57)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBplGrass(on root: SCNNode) {
        if root.childNode(withName: "htBplGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBplGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBaptisiaLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.42)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBplButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBplButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBplButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBaptisiaLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.67)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBplStone(on root: SCNNode) {
        if root.childNode(withName: "htBplStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBplStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBaptisiaLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.67)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBplSoil(on root: SCNNode) {
        if root.childNode(withName: "htBplSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBplSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBaptisiaLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBplCloth(on root: SCNNode) {
        if root.childNode(withName: "htBplCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBplCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBaptisiaLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBplBase(on root: SCNNode) {
        if root.childNode(withName: "htBplBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBplBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBaptisiaLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBplShadow(on root: SCNNode) {
        if root.childNode(withName: "htBplShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBplShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBaptisiaLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBaptisiaLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
