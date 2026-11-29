import SceneKit
import UIKit

/// Soft HT SoftRosetteHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosetteHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addISBBlooms(on: root)
        addISBStems(on: root)
        addISBLeaves(on: root)
        addISBBees(on: root)
        addISBDew(on: root)
        addISBGrass(on: root)
        addISBButterfly(on: root)
        addISBStone(on: root)
        addISBSoil(on: root)
        addISBCloth(on: root)
        addISBBase(on: root)
        addISBShadow(on: root)
        polishSoftRosetteHangerMossCrestMaterials(on: root)
    }

    private static func addISBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htISBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosetteHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISBStems(on root: SCNNode) {
        if root.childNode(withName: "htISBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosetteHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htISBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosetteHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addISBBees(on root: SCNNode) {
        if root.childNode(withName: "htISBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosetteHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISBDew(on root: SCNNode) {
        if root.childNode(withName: "htISBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosetteHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addISBGrass(on root: SCNNode) {
        if root.childNode(withName: "htISBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosetteHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addISBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htISBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosetteHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISBStone(on root: SCNNode) {
        if root.childNode(withName: "htISBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosetteHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISBSoil(on root: SCNNode) {
        if root.childNode(withName: "htISBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRosetteHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISBCloth(on root: SCNNode) {
        if root.childNode(withName: "htISBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRosetteHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISBBase(on root: SCNNode) {
        if root.childNode(withName: "htISBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRosetteHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISBShadow(on root: SCNNode) {
        if root.childNode(withName: "htISBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRosetteHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosetteHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
