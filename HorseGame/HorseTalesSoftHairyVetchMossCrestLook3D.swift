import SceneKit
import UIKit

/// Soft HT SoftHairyVetchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHairyVetchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAARBlooms(on: root)
        addAARStems(on: root)
        addAARLeaves(on: root)
        addAARBees(on: root)
        addAARDew(on: root)
        addAARGrass(on: root)
        addAARButterfly(on: root)
        addAARStone(on: root)
        addAARSoil(on: root)
        addAARCloth(on: root)
        addAARBase(on: root)
        addAARShadow(on: root)
        polishSoftHairyVetchMossCrestMaterials(on: root)
    }

    private static func addAARBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAARBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAARBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHairyVetchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAARStems(on root: SCNNode) {
        if root.childNode(withName: "htAARStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAARStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHairyVetchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAARLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAARLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAARLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHairyVetchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAARBees(on root: SCNNode) {
        if root.childNode(withName: "htAARBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAARBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHairyVetchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAARDew(on root: SCNNode) {
        if root.childNode(withName: "htAARDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAARDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHairyVetchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAARGrass(on root: SCNNode) {
        if root.childNode(withName: "htAARGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAARGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHairyVetchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAARButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAARButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAARButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHairyVetchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAARStone(on root: SCNNode) {
        if root.childNode(withName: "htAARStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAARStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHairyVetchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAARSoil(on root: SCNNode) {
        if root.childNode(withName: "htAARSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAARSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHairyVetchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAARCloth(on root: SCNNode) {
        if root.childNode(withName: "htAARCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAARCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHairyVetchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAARBase(on root: SCNNode) {
        if root.childNode(withName: "htAARBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAARBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHairyVetchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAARShadow(on root: SCNNode) {
        if root.childNode(withName: "htAARShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAARShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHairyVetchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHairyVetchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
