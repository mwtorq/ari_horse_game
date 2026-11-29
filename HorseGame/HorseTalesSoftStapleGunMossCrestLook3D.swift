import SceneKit
import UIKit

/// Soft HT SoftStapleGunMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStapleGunMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCJPBlooms(on: root)
        addCJPStems(on: root)
        addCJPLeaves(on: root)
        addCJPBees(on: root)
        addCJPDew(on: root)
        addCJPGrass(on: root)
        addCJPButterfly(on: root)
        addCJPStone(on: root)
        addCJPSoil(on: root)
        addCJPCloth(on: root)
        addCJPBase(on: root)
        addCJPShadow(on: root)
        polishSoftStapleGunMossCrestMaterials(on: root)
    }

    private static func addCJPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCJPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJPBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softStapleGunMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJPStems(on root: SCNNode) {
        if root.childNode(withName: "htCJPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJPStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softStapleGunMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCJPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJPLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softStapleGunMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCJPBees(on root: SCNNode) {
        if root.childNode(withName: "htCJPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJPBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softStapleGunMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJPDew(on root: SCNNode) {
        if root.childNode(withName: "htCJPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJPDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softStapleGunMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCJPGrass(on root: SCNNode) {
        if root.childNode(withName: "htCJPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJPGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softStapleGunMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCJPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCJPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJPButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softStapleGunMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJPStone(on root: SCNNode) {
        if root.childNode(withName: "htCJPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJPStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softStapleGunMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJPSoil(on root: SCNNode) {
        if root.childNode(withName: "htCJPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJPSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStapleGunMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJPCloth(on root: SCNNode) {
        if root.childNode(withName: "htCJPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJPCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStapleGunMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJPBase(on root: SCNNode) {
        if root.childNode(withName: "htCJPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJPBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStapleGunMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJPShadow(on root: SCNNode) {
        if root.childNode(withName: "htCJPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJPShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStapleGunMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStapleGunMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
