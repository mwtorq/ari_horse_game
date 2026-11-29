import SceneKit
import UIKit

/// Soft HT SoftStallKitHayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallKitHayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHJIBlooms(on: root)
        addHJIStems(on: root)
        addHJILeaves(on: root)
        addHJIBees(on: root)
        addHJIDew(on: root)
        addHJIGrass(on: root)
        addHJIButterfly(on: root)
        addHJIStone(on: root)
        addHJISoil(on: root)
        addHJICloth(on: root)
        addHJIBase(on: root)
        addHJIShadow(on: root)
        polishSoftStallKitHayMossCrestMaterials(on: root)
    }

    private static func addHJIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHJIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJIBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallKitHayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJIStems(on root: SCNNode) {
        if root.childNode(withName: "htHJIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJIStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallKitHayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJILeaves(on root: SCNNode) {
        if root.childNode(withName: "htHJILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJILeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallKitHayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHJIBees(on root: SCNNode) {
        if root.childNode(withName: "htHJIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJIBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallKitHayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJIDew(on root: SCNNode) {
        if root.childNode(withName: "htHJIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJIDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallKitHayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHJIGrass(on root: SCNNode) {
        if root.childNode(withName: "htHJIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJIGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallKitHayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHJIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHJIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJIButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallKitHayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJIStone(on root: SCNNode) {
        if root.childNode(withName: "htHJIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJIStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallKitHayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJISoil(on root: SCNNode) {
        if root.childNode(withName: "htHJISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJISoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStallKitHayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJICloth(on root: SCNNode) {
        if root.childNode(withName: "htHJICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJICloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStallKitHayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJIBase(on root: SCNNode) {
        if root.childNode(withName: "htHJIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJIBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStallKitHayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJIShadow(on root: SCNNode) {
        if root.childNode(withName: "htHJIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJIShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStallKitHayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallKitHayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
