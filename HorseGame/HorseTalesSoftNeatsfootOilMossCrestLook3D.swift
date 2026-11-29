import SceneKit
import UIKit

/// Soft HT SoftNeatsfootOilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeatsfootOilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBFLBlooms(on: root)
        addBFLStems(on: root)
        addBFLLeaves(on: root)
        addBFLBees(on: root)
        addBFLDew(on: root)
        addBFLGrass(on: root)
        addBFLButterfly(on: root)
        addBFLStone(on: root)
        addBFLSoil(on: root)
        addBFLCloth(on: root)
        addBFLBase(on: root)
        addBFLShadow(on: root)
        polishSoftNeatsfootOilMossCrestMaterials(on: root)
    }

    private static func addBFLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBFLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFLBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeatsfootOilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFLStems(on root: SCNNode) {
        if root.childNode(withName: "htBFLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFLStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeatsfootOilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBFLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFLLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeatsfootOilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBFLBees(on root: SCNNode) {
        if root.childNode(withName: "htBFLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFLBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeatsfootOilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFLDew(on root: SCNNode) {
        if root.childNode(withName: "htBFLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFLDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeatsfootOilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBFLGrass(on root: SCNNode) {
        if root.childNode(withName: "htBFLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFLGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeatsfootOilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBFLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBFLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFLButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeatsfootOilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFLStone(on root: SCNNode) {
        if root.childNode(withName: "htBFLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFLStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeatsfootOilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFLSoil(on root: SCNNode) {
        if root.childNode(withName: "htBFLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFLSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNeatsfootOilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFLCloth(on root: SCNNode) {
        if root.childNode(withName: "htBFLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFLCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNeatsfootOilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFLBase(on root: SCNNode) {
        if root.childNode(withName: "htBFLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFLBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNeatsfootOilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFLShadow(on root: SCNNode) {
        if root.childNode(withName: "htBFLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFLShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNeatsfootOilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeatsfootOilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
