import SceneKit
import UIKit

/// Soft HT SoftBedLinerKitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBedLinerKitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEQUBlooms(on: root)
        addEQUStems(on: root)
        addEQULeaves(on: root)
        addEQUBees(on: root)
        addEQUDew(on: root)
        addEQUGrass(on: root)
        addEQUButterfly(on: root)
        addEQUStone(on: root)
        addEQUSoil(on: root)
        addEQUCloth(on: root)
        addEQUBase(on: root)
        addEQUShadow(on: root)
        polishSoftBedLinerKitMossCrestMaterials(on: root)
    }

    private static func addEQUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEQUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQUBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBedLinerKitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQUStems(on root: SCNNode) {
        if root.childNode(withName: "htEQUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQUStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBedLinerKitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQULeaves(on root: SCNNode) {
        if root.childNode(withName: "htEQULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQULeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBedLinerKitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEQUBees(on root: SCNNode) {
        if root.childNode(withName: "htEQUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQUBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBedLinerKitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQUDew(on root: SCNNode) {
        if root.childNode(withName: "htEQUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQUDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBedLinerKitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEQUGrass(on root: SCNNode) {
        if root.childNode(withName: "htEQUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQUGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBedLinerKitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEQUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEQUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQUButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBedLinerKitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQUStone(on root: SCNNode) {
        if root.childNode(withName: "htEQUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQUStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBedLinerKitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQUSoil(on root: SCNNode) {
        if root.childNode(withName: "htEQUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQUSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBedLinerKitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQUCloth(on root: SCNNode) {
        if root.childNode(withName: "htEQUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQUCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBedLinerKitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQUBase(on root: SCNNode) {
        if root.childNode(withName: "htEQUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQUBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBedLinerKitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQUShadow(on root: SCNNode) {
        if root.childNode(withName: "htEQUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQUShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBedLinerKitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBedLinerKitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
