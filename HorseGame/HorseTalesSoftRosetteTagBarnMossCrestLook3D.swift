import SceneKit
import UIKit

/// Soft HT SoftRosetteTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosetteTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIRUBlooms(on: root)
        addIRUStems(on: root)
        addIRULeaves(on: root)
        addIRUBees(on: root)
        addIRUDew(on: root)
        addIRUGrass(on: root)
        addIRUButterfly(on: root)
        addIRUStone(on: root)
        addIRUSoil(on: root)
        addIRUCloth(on: root)
        addIRUBase(on: root)
        addIRUShadow(on: root)
        polishSoftRosetteTagBarnMossCrestMaterials(on: root)
    }

    private static func addIRUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIRUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRUBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosetteTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRUStems(on root: SCNNode) {
        if root.childNode(withName: "htIRUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRUStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosetteTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRULeaves(on root: SCNNode) {
        if root.childNode(withName: "htIRULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRULeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosetteTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIRUBees(on root: SCNNode) {
        if root.childNode(withName: "htIRUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRUBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosetteTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRUDew(on root: SCNNode) {
        if root.childNode(withName: "htIRUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRUDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosetteTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIRUGrass(on root: SCNNode) {
        if root.childNode(withName: "htIRUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRUGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosetteTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIRUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIRUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRUButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosetteTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRUStone(on root: SCNNode) {
        if root.childNode(withName: "htIRUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRUStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosetteTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRUSoil(on root: SCNNode) {
        if root.childNode(withName: "htIRUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRUSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRosetteTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRUCloth(on root: SCNNode) {
        if root.childNode(withName: "htIRUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRUCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRosetteTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRUBase(on root: SCNNode) {
        if root.childNode(withName: "htIRUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRUBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRosetteTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRUShadow(on root: SCNNode) {
        if root.childNode(withName: "htIRUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRUShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRosetteTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosetteTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
