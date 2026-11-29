import SceneKit
import UIKit

/// Soft HT SoftSiloMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSiloMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFbwBlooms(on: root)
        addFbwStems(on: root)
        addFbwLeaves(on: root)
        addFbwBees(on: root)
        addFbwDew(on: root)
        addFbwGrass(on: root)
        addFbwButterfly(on: root)
        addFbwStone(on: root)
        addFbwSoil(on: root)
        addFbwCloth(on: root)
        addFbwBase(on: root)
        addFbwShadow(on: root)
        polishSoftSiloMossCrestMaterials(on: root)
    }

    private static func addFbwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFbwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbwBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSiloMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFbwStems(on root: SCNNode) {
        if root.childNode(withName: "htFbwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbwStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSiloMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFbwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFbwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbwLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSiloMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFbwBees(on root: SCNNode) {
        if root.childNode(withName: "htFbwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbwBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSiloMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFbwDew(on root: SCNNode) {
        if root.childNode(withName: "htFbwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbwDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSiloMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFbwGrass(on root: SCNNode) {
        if root.childNode(withName: "htFbwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbwGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSiloMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFbwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFbwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbwButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSiloMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFbwStone(on root: SCNNode) {
        if root.childNode(withName: "htFbwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbwStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSiloMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFbwSoil(on root: SCNNode) {
        if root.childNode(withName: "htFbwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbwSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSiloMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFbwCloth(on root: SCNNode) {
        if root.childNode(withName: "htFbwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbwCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSiloMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFbwBase(on root: SCNNode) {
        if root.childNode(withName: "htFbwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbwBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSiloMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFbwShadow(on root: SCNNode) {
        if root.childNode(withName: "htFbwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbwShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSiloMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSiloMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
