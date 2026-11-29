import SceneKit
import UIKit

/// Soft HT SoftChickFluffMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChickFluffMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLbiBlooms(on: root)
        addLbiStems(on: root)
        addLbiLeaves(on: root)
        addLbiBees(on: root)
        addLbiDew(on: root)
        addLbiGrass(on: root)
        addLbiButterfly(on: root)
        addLbiStone(on: root)
        addLbiSoil(on: root)
        addLbiCloth(on: root)
        addLbiBase(on: root)
        addLbiShadow(on: root)
        polishSoftChickFluffMossCrestMaterials(on: root)
    }

    private static func addLbiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLbiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbiBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softChickFluffMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLbiStems(on root: SCNNode) {
        if root.childNode(withName: "htLbiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbiStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softChickFluffMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLbiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLbiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbiLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softChickFluffMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLbiBees(on root: SCNNode) {
        if root.childNode(withName: "htLbiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbiBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softChickFluffMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLbiDew(on root: SCNNode) {
        if root.childNode(withName: "htLbiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbiDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softChickFluffMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLbiGrass(on root: SCNNode) {
        if root.childNode(withName: "htLbiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbiGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softChickFluffMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLbiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLbiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbiButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softChickFluffMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLbiStone(on root: SCNNode) {
        if root.childNode(withName: "htLbiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbiStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softChickFluffMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLbiSoil(on root: SCNNode) {
        if root.childNode(withName: "htLbiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbiSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChickFluffMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLbiCloth(on root: SCNNode) {
        if root.childNode(withName: "htLbiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbiCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChickFluffMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLbiBase(on root: SCNNode) {
        if root.childNode(withName: "htLbiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbiBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChickFluffMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLbiShadow(on root: SCNNode) {
        if root.childNode(withName: "htLbiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbiShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChickFluffMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChickFluffMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
