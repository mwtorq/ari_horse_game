import SceneKit
import UIKit

/// Soft HT SoftConeWhiteBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftConeWhiteBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFNIBlooms(on: root)
        addFNIStems(on: root)
        addFNILeaves(on: root)
        addFNIBees(on: root)
        addFNIDew(on: root)
        addFNIGrass(on: root)
        addFNIButterfly(on: root)
        addFNIStone(on: root)
        addFNISoil(on: root)
        addFNICloth(on: root)
        addFNIBase(on: root)
        addFNIShadow(on: root)
        polishSoftConeWhiteBarnMossCrestMaterials(on: root)
    }

    private static func addFNIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFNIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNIBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softConeWhiteBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNIStems(on root: SCNNode) {
        if root.childNode(withName: "htFNIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNIStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softConeWhiteBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNILeaves(on root: SCNNode) {
        if root.childNode(withName: "htFNILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNILeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softConeWhiteBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFNIBees(on root: SCNNode) {
        if root.childNode(withName: "htFNIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNIBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softConeWhiteBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNIDew(on root: SCNNode) {
        if root.childNode(withName: "htFNIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNIDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softConeWhiteBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFNIGrass(on root: SCNNode) {
        if root.childNode(withName: "htFNIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNIGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softConeWhiteBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFNIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFNIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNIButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softConeWhiteBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNIStone(on root: SCNNode) {
        if root.childNode(withName: "htFNIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNIStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softConeWhiteBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNISoil(on root: SCNNode) {
        if root.childNode(withName: "htFNISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNISoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softConeWhiteBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNICloth(on root: SCNNode) {
        if root.childNode(withName: "htFNICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNICloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softConeWhiteBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNIBase(on root: SCNNode) {
        if root.childNode(withName: "htFNIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNIBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softConeWhiteBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNIShadow(on root: SCNNode) {
        if root.childNode(withName: "htFNIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNIShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softConeWhiteBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftConeWhiteBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
