import SceneKit
import UIKit

/// Soft HT SoftBrickHammerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBrickHammerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDANBlooms(on: root)
        addDANStems(on: root)
        addDANLeaves(on: root)
        addDANBees(on: root)
        addDANDew(on: root)
        addDANGrass(on: root)
        addDANButterfly(on: root)
        addDANStone(on: root)
        addDANSoil(on: root)
        addDANCloth(on: root)
        addDANBase(on: root)
        addDANShadow(on: root)
        polishSoftBrickHammerMossCrestMaterials(on: root)
    }

    private static func addDANBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDANBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDANBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBrickHammerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDANStems(on root: SCNNode) {
        if root.childNode(withName: "htDANStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDANStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBrickHammerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDANLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDANLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDANLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBrickHammerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDANBees(on root: SCNNode) {
        if root.childNode(withName: "htDANBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDANBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBrickHammerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDANDew(on root: SCNNode) {
        if root.childNode(withName: "htDANDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDANDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBrickHammerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDANGrass(on root: SCNNode) {
        if root.childNode(withName: "htDANGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDANGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBrickHammerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDANButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDANButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDANButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBrickHammerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDANStone(on root: SCNNode) {
        if root.childNode(withName: "htDANStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDANStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBrickHammerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDANSoil(on root: SCNNode) {
        if root.childNode(withName: "htDANSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDANSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBrickHammerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDANCloth(on root: SCNNode) {
        if root.childNode(withName: "htDANCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDANCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBrickHammerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDANBase(on root: SCNNode) {
        if root.childNode(withName: "htDANBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDANBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBrickHammerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDANShadow(on root: SCNNode) {
        if root.childNode(withName: "htDANShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDANShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBrickHammerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBrickHammerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
