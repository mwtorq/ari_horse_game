import SceneKit
import UIKit

/// Soft HT SoftSoftRideBootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSoftRideBootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCHNBlooms(on: root)
        addCHNStems(on: root)
        addCHNLeaves(on: root)
        addCHNBees(on: root)
        addCHNDew(on: root)
        addCHNGrass(on: root)
        addCHNButterfly(on: root)
        addCHNStone(on: root)
        addCHNSoil(on: root)
        addCHNCloth(on: root)
        addCHNBase(on: root)
        addCHNShadow(on: root)
        polishSoftSoftRideBootMossCrestMaterials(on: root)
    }

    private static func addCHNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCHNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSoftRideBootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHNStems(on root: SCNNode) {
        if root.childNode(withName: "htCHNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSoftRideBootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCHNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSoftRideBootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCHNBees(on root: SCNNode) {
        if root.childNode(withName: "htCHNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSoftRideBootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHNDew(on root: SCNNode) {
        if root.childNode(withName: "htCHNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSoftRideBootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCHNGrass(on root: SCNNode) {
        if root.childNode(withName: "htCHNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSoftRideBootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCHNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCHNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSoftRideBootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHNStone(on root: SCNNode) {
        if root.childNode(withName: "htCHNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSoftRideBootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHNSoil(on root: SCNNode) {
        if root.childNode(withName: "htCHNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSoftRideBootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHNCloth(on root: SCNNode) {
        if root.childNode(withName: "htCHNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSoftRideBootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHNBase(on root: SCNNode) {
        if root.childNode(withName: "htCHNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSoftRideBootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHNShadow(on root: SCNNode) {
        if root.childNode(withName: "htCHNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSoftRideBootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSoftRideBootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
