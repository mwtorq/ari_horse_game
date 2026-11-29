import SceneKit
import UIKit

/// Soft HT SoftStableLaundMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableLaundMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGRPBlooms(on: root)
        addGRPStems(on: root)
        addGRPLeaves(on: root)
        addGRPBees(on: root)
        addGRPDew(on: root)
        addGRPGrass(on: root)
        addGRPButterfly(on: root)
        addGRPStone(on: root)
        addGRPSoil(on: root)
        addGRPCloth(on: root)
        addGRPBase(on: root)
        addGRPShadow(on: root)
        polishSoftStableLaundMossCrestMaterials(on: root)
    }

    private static func addGRPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGRPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableLaundMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRPStems(on root: SCNNode) {
        if root.childNode(withName: "htGRPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableLaundMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGRPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableLaundMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGRPBees(on root: SCNNode) {
        if root.childNode(withName: "htGRPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableLaundMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRPDew(on root: SCNNode) {
        if root.childNode(withName: "htGRPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableLaundMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGRPGrass(on root: SCNNode) {
        if root.childNode(withName: "htGRPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableLaundMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGRPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGRPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableLaundMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRPStone(on root: SCNNode) {
        if root.childNode(withName: "htGRPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableLaundMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRPSoil(on root: SCNNode) {
        if root.childNode(withName: "htGRPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStableLaundMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRPCloth(on root: SCNNode) {
        if root.childNode(withName: "htGRPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStableLaundMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRPBase(on root: SCNNode) {
        if root.childNode(withName: "htGRPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStableLaundMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRPShadow(on root: SCNNode) {
        if root.childNode(withName: "htGRPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStableLaundMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableLaundMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
