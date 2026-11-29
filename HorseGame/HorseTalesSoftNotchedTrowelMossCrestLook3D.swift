import SceneKit
import UIKit

/// Soft HT SoftNotchedTrowelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNotchedTrowelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDGIBlooms(on: root)
        addDGIStems(on: root)
        addDGILeaves(on: root)
        addDGIBees(on: root)
        addDGIDew(on: root)
        addDGIGrass(on: root)
        addDGIButterfly(on: root)
        addDGIStone(on: root)
        addDGISoil(on: root)
        addDGICloth(on: root)
        addDGIBase(on: root)
        addDGIShadow(on: root)
        polishSoftNotchedTrowelMossCrestMaterials(on: root)
    }

    private static func addDGIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDGIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNotchedTrowelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGIStems(on root: SCNNode) {
        if root.childNode(withName: "htDGIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNotchedTrowelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGILeaves(on root: SCNNode) {
        if root.childNode(withName: "htDGILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNotchedTrowelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDGIBees(on root: SCNNode) {
        if root.childNode(withName: "htDGIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNotchedTrowelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGIDew(on root: SCNNode) {
        if root.childNode(withName: "htDGIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNotchedTrowelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDGIGrass(on root: SCNNode) {
        if root.childNode(withName: "htDGIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNotchedTrowelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDGIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDGIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNotchedTrowelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGIStone(on root: SCNNode) {
        if root.childNode(withName: "htDGIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNotchedTrowelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGISoil(on root: SCNNode) {
        if root.childNode(withName: "htDGISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNotchedTrowelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGICloth(on root: SCNNode) {
        if root.childNode(withName: "htDGICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNotchedTrowelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGIBase(on root: SCNNode) {
        if root.childNode(withName: "htDGIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNotchedTrowelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGIShadow(on root: SCNNode) {
        if root.childNode(withName: "htDGIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNotchedTrowelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNotchedTrowelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
