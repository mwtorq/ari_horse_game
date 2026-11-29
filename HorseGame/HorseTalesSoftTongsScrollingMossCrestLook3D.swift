import SceneKit
import UIKit

/// Soft HT SoftTongsScrollingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTongsScrollingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEYOBlooms(on: root)
        addEYOStems(on: root)
        addEYOLeaves(on: root)
        addEYOBees(on: root)
        addEYODew(on: root)
        addEYOGrass(on: root)
        addEYOButterfly(on: root)
        addEYOStone(on: root)
        addEYOSoil(on: root)
        addEYOCloth(on: root)
        addEYOBase(on: root)
        addEYOShadow(on: root)
        polishSoftTongsScrollingMossCrestMaterials(on: root)
    }

    private static func addEYOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEYOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYOBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTongsScrollingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYOStems(on root: SCNNode) {
        if root.childNode(withName: "htEYOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYOStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTongsScrollingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEYOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYOLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTongsScrollingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEYOBees(on root: SCNNode) {
        if root.childNode(withName: "htEYOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYOBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTongsScrollingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYODew(on root: SCNNode) {
        if root.childNode(withName: "htEYODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYODew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTongsScrollingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEYOGrass(on root: SCNNode) {
        if root.childNode(withName: "htEYOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYOGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTongsScrollingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEYOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEYOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYOButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTongsScrollingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYOStone(on root: SCNNode) {
        if root.childNode(withName: "htEYOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYOStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTongsScrollingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYOSoil(on root: SCNNode) {
        if root.childNode(withName: "htEYOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYOSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTongsScrollingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYOCloth(on root: SCNNode) {
        if root.childNode(withName: "htEYOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYOCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTongsScrollingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYOBase(on root: SCNNode) {
        if root.childNode(withName: "htEYOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYOBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTongsScrollingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYOShadow(on root: SCNNode) {
        if root.childNode(withName: "htEYOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYOShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTongsScrollingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTongsScrollingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
