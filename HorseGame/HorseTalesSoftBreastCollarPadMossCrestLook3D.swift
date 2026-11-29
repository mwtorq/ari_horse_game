import SceneKit
import UIKit

/// Soft HT SoftBreastCollarPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreastCollarPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBVDBlooms(on: root)
        addBVDStems(on: root)
        addBVDLeaves(on: root)
        addBVDBees(on: root)
        addBVDDew(on: root)
        addBVDGrass(on: root)
        addBVDButterfly(on: root)
        addBVDStone(on: root)
        addBVDSoil(on: root)
        addBVDCloth(on: root)
        addBVDBase(on: root)
        addBVDShadow(on: root)
        polishSoftBreastCollarPadMossCrestMaterials(on: root)
    }

    private static func addBVDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBVDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVDBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreastCollarPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVDStems(on root: SCNNode) {
        if root.childNode(withName: "htBVDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVDStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreastCollarPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBVDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVDLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreastCollarPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBVDBees(on root: SCNNode) {
        if root.childNode(withName: "htBVDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVDBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreastCollarPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVDDew(on root: SCNNode) {
        if root.childNode(withName: "htBVDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVDDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreastCollarPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBVDGrass(on root: SCNNode) {
        if root.childNode(withName: "htBVDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVDGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreastCollarPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBVDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBVDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVDButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreastCollarPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVDStone(on root: SCNNode) {
        if root.childNode(withName: "htBVDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVDStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreastCollarPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVDSoil(on root: SCNNode) {
        if root.childNode(withName: "htBVDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVDSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBreastCollarPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVDCloth(on root: SCNNode) {
        if root.childNode(withName: "htBVDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVDCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBreastCollarPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVDBase(on root: SCNNode) {
        if root.childNode(withName: "htBVDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVDBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBreastCollarPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVDShadow(on root: SCNNode) {
        if root.childNode(withName: "htBVDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVDShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBreastCollarPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreastCollarPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
