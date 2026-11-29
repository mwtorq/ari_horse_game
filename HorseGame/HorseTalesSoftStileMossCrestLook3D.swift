import SceneKit
import UIKit

/// Soft HT SoftStileMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStileMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDbxBlooms(on: root)
        addDbxStems(on: root)
        addDbxLeaves(on: root)
        addDbxBees(on: root)
        addDbxDew(on: root)
        addDbxGrass(on: root)
        addDbxButterfly(on: root)
        addDbxStone(on: root)
        addDbxSoil(on: root)
        addDbxCloth(on: root)
        addDbxBase(on: root)
        addDbxShadow(on: root)
        polishSoftStileMossCrestMaterials(on: root)
    }

    private static func addDbxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDbxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbxBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStileMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDbxStems(on root: SCNNode) {
        if root.childNode(withName: "htDbxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbxStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStileMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDbxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDbxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbxLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStileMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDbxBees(on root: SCNNode) {
        if root.childNode(withName: "htDbxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbxBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStileMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDbxDew(on root: SCNNode) {
        if root.childNode(withName: "htDbxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbxDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStileMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDbxGrass(on root: SCNNode) {
        if root.childNode(withName: "htDbxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbxGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStileMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDbxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDbxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbxButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStileMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDbxStone(on root: SCNNode) {
        if root.childNode(withName: "htDbxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbxStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStileMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDbxSoil(on root: SCNNode) {
        if root.childNode(withName: "htDbxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbxSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStileMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDbxCloth(on root: SCNNode) {
        if root.childNode(withName: "htDbxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbxCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStileMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDbxBase(on root: SCNNode) {
        if root.childNode(withName: "htDbxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbxBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStileMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDbxShadow(on root: SCNNode) {
        if root.childNode(withName: "htDbxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbxShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStileMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStileMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
