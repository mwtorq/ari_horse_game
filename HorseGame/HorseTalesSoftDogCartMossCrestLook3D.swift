import SceneKit
import UIKit

/// Soft HT SoftDogCartMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDogCartMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBZLBlooms(on: root)
        addBZLStems(on: root)
        addBZLLeaves(on: root)
        addBZLBees(on: root)
        addBZLDew(on: root)
        addBZLGrass(on: root)
        addBZLButterfly(on: root)
        addBZLStone(on: root)
        addBZLSoil(on: root)
        addBZLCloth(on: root)
        addBZLBase(on: root)
        addBZLShadow(on: root)
        polishSoftDogCartMossCrestMaterials(on: root)
    }

    private static func addBZLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBZLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZLBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softDogCartMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZLStems(on root: SCNNode) {
        if root.childNode(withName: "htBZLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZLStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softDogCartMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBZLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZLLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softDogCartMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBZLBees(on root: SCNNode) {
        if root.childNode(withName: "htBZLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZLBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softDogCartMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZLDew(on root: SCNNode) {
        if root.childNode(withName: "htBZLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZLDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softDogCartMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBZLGrass(on root: SCNNode) {
        if root.childNode(withName: "htBZLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZLGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softDogCartMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBZLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBZLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZLButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softDogCartMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZLStone(on root: SCNNode) {
        if root.childNode(withName: "htBZLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZLStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softDogCartMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZLSoil(on root: SCNNode) {
        if root.childNode(withName: "htBZLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZLSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDogCartMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZLCloth(on root: SCNNode) {
        if root.childNode(withName: "htBZLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZLCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDogCartMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZLBase(on root: SCNNode) {
        if root.childNode(withName: "htBZLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZLBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDogCartMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZLShadow(on root: SCNNode) {
        if root.childNode(withName: "htBZLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZLShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDogCartMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDogCartMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
